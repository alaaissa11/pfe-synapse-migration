package com.example.synapse.ui.presentation.fragments.recognition


import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.repeatOnLifecycle
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddRecognitionRequest
import com.example.domain.recognition.model.dto.AddRecognitionResponse
import com.example.domain.recognition.model.dto.GetRecognitionTypesResponse
import com.example.domain.recognition.usecase.AddRecognitionUseCase
import com.example.domain.recognition.usecase.GetRecognitonTypeUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Param_GetAllRecognitionType
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_AddRecognition
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import javax.inject.Inject
import okhttp3.Request




@HiltViewModel
class RecognitionStepTwoViewModel @Inject constructor(
    private val getRecognitionTypeUseCase: GetRecognitonTypeUseCase,
    private val addRecognitionUseCase: AddRecognitionUseCase

) :
    ViewModel(),
    LifecycleObserver {
    private val _recognitiontypes =
        MutableStateFlow<BaseResult<GetRecognitionTypesResponse,
                String>>(BaseResult.Init)
    val recognitiontypes: StateFlow<BaseResult<GetRecognitionTypesResponse,
            String>>
        get() = _recognitiontypes

    private val _addrecognition =
        MutableStateFlow<BaseResult<AddRecognitionResponse,
                String>>(BaseResult.Init)
    val addrecognition: StateFlow<BaseResult<AddRecognitionResponse,
            String>>
        get() = _addrecognition


    fun getRecognitionTypes() {
        viewModelScope.launch {
            getRecognitionTypeUseCase.invoke("http://192.168.1.20:42900/api/" + Param_GetAllRecognitionType)
                .onStart {
                    _recognitiontypes.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _recognitiontypes.value = it
                        }

                        is BaseResult.ErrorWrongEntry -> {
                            _recognitiontypes.value = it
                        }

                        is BaseResult.ErrorUnknown -> {
                            _recognitiontypes.value = it
                        }

                        else -> {}
                    }
                }
        }
    }

    fun addRecognition(addRecognitionRequest: AddRecognitionRequest) {
        viewModelScope.launch {
            addRecognitionUseCase.invoke(
                "http://192.168.1.20:42900/api/"+ Recognition_AddRecognition,
                addRecognitionRequest
            )
                .onStart {
                    _addrecognition.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _addrecognition.value = it
                        }

                        is BaseResult.ErrorWrongEntry -> {
                            _addrecognition.value = it
                        }

                        is BaseResult.ErrorUnknown -> {
                            _addrecognition.value = it
                        }

                        else -> {}
                    }
                }
        }

    }

    fun getPoints(
        userId: String,
        lifecycle: Lifecycle,
        onResult: (BaseResult<Int, String>) -> Unit
    ) {
        viewModelScope.launch(Dispatchers.IO) {
            lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
                try {
                    withContext(Dispatchers.Main) {
                        onResult(BaseResult.Loading)
                    }
                    val url = "http://192.168.1.20:42900/api/Recognition/$userId"

                    val client = OkHttpClient()
                    val request = Request.Builder()
                        .url(url)
                        .get()
                        .build()

                    val response = client.newCall(request).execute()
                    if (response.isSuccessful) {
                        val bodyString = response.body?.string()
                        // Supposons que le backend retourne directement un int en JSON ou juste un nombre
                        // Si c’est un int brut, tu peux parser comme ça :
                        val points = bodyString?.toIntOrNull() ?: 0

                        withContext(Dispatchers.Main) {
                            onResult(BaseResult.Success(points))
                        }
                    } else {
                        withContext(Dispatchers.Main) {
                            onResult(BaseResult.ErrorUnknown("Error ${response.code}"))
                        }
                    }
                } catch (e: Exception) {
                    withContext(Dispatchers.Main) {
                        onResult(BaseResult.ErrorUnknown(e.localizedMessage ?: "Unknown error"))
                    }
                }
            }
        }
    }

}


