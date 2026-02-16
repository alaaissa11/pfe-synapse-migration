package com.example.synapse.ui.presentation.fragments.recognition

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddRecognitionRequest
import com.example.domain.recognition.model.dto.AddRecognitionResponse
import com.example.domain.recognition.usecase.AddRecognitionUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_AddRecognition
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class RecognitionPreviewViewModel @Inject constructor(
    private val addRecognitionUseCase: AddRecognitionUseCase
) :
    ViewModel(),
    LifecycleObserver {
    private val _addrecognition =
        MutableStateFlow<BaseResult<AddRecognitionResponse,
                String>>(BaseResult.Init)
    val addrecognition: StateFlow<BaseResult<AddRecognitionResponse,
            String>>
        get() = _addrecognition

    fun addRecognition(addRecognitionRequest: AddRecognitionRequest) {
        viewModelScope.launch {
            addRecognitionUseCase.invoke("http://192.168.1.20:42900/api/" + Recognition_AddRecognition,
                addRecognitionRequest)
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

}
