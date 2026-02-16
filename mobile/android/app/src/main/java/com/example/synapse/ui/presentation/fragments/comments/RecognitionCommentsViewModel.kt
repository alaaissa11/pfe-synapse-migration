package com.example.synapse.ui.presentation.fragments.comments

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.usecase.AddCommentOrLikeUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_AddCommentOrLikRecognition
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class RecognitionCommentsViewModel @Inject constructor(
    private val addCommentOrLikeUseCase: AddCommentOrLikeUseCase
) :
    ViewModel(),
    LifecycleObserver {
    var _likeOrComment =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val likeOrComment: StateFlow<BaseResult<Boolean,
            String>>
        get() = _likeOrComment

    fun addOrLikeCommentaire(addCommentOrLikeRecognitionRequest: AddCommentOrLikeRecognitionRequest) {
        viewModelScope.launch {
            addCommentOrLikeUseCase.invoke(
                "http://192.168.1.20:42900/api/" + Recognition_AddCommentOrLikRecognition,
                addCommentOrLikeRecognitionRequest
            )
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
