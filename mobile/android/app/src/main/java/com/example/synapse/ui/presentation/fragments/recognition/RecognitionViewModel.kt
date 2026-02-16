package com.example.synapse.ui.presentation.fragments.recognition

import androidx.lifecycle.*
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.usecase.AddCommentOrLikeUseCase
import com.example.domain.recognition.usecase.GetRecognitionFeedUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_AddCommentOrLikRecognition
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetRecognitionFeed
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@HiltViewModel
class RecognitionViewModel @Inject constructor(
    private val getRecognitionfeedUseCase: GetRecognitionFeedUseCase,
    private val addCommentOrLikeUseCase: AddCommentOrLikeUseCase

) :
    ViewModel(),
    LifecycleObserver {


//    private val _recognitionfeed =
//        MutableStateFlow<BaseResult<ArrayList<Recognition>,
//                String>>(BaseResult.Init)
//    val recognitionfeed: StateFlow<BaseResult<ArrayList<Recognition>,
//            String>>
//        get() = _recognitionfeed


    private val _likeOrComment =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val likeOrComment: StateFlow<BaseResult<Boolean,
            String>>
        get() = _likeOrComment


    fun getRecognitionFeed(userId: String, lifecycle: Lifecycle, onResult: (BaseResult<ArrayList<Recognition>,String>) -> Unit) {
        viewModelScope.launch(Dispatchers.IO) {
            lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
                getRecognitionfeedUseCase.invoke(
                    "http://192.168.1.20:42900/api/" + Recognition_GetRecognitionFeed,
                    userId
                ).onStart {
                    withContext(Dispatchers.Main){
                        onResult.invoke(BaseResult.Loading)
                    }
                }.collect {
                    withContext(Dispatchers.Main){
                        onResult.invoke(it)
                    }
                }
            }
        }
    }

    fun addOrLikeCommentaire(addCommentOrLikeRecognitionRequest: AddCommentOrLikeRecognitionRequest) {
        viewModelScope.launch(Dispatchers.IO) {
            addCommentOrLikeUseCase.invoke("http://192.168.1.20:42900/api/" + Recognition_AddCommentOrLikRecognition,
                addCommentOrLikeRecognitionRequest)
                .onStart {
                    _likeOrComment.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _likeOrComment.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _likeOrComment.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _likeOrComment.value = it
                        }
                        else -> {}
                    }
                }
        }
    }


}
