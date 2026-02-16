package com.example.synapse.ui.presentation.fragments.home

import android.content.Context
import androidx.lifecycle.*
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.toLocalUser
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.domain.notifications.model.dto.GetListNotificationsReponse
import com.example.domain.notifications.usecase.NotificationUseCases
import com.example.domain.objectives.model.Objective
import com.example.domain.objectives.usecase.GetObjectivesForCollabUseCase
import com.example.domain.points.dto.GetPointsbyUserResponse
import com.example.domain.points.dto.ResetPointsRequest
import com.example.domain.points.usecase.GetPointsbyUserUseCase
import com.example.domain.points.usecase.ResetPointsUseCase
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.usecase.AddCommentOrLikeUseCase
import com.example.domain.recognition.usecase.GetRecognitionFeedUseCase
import com.example.domain.user.authentification.usecase.GetRemoteUserUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Param_GetObjectifByIdCollab
import com.example.synapse.ui.presentation.utils.Endpoints.Param_ReseatGivebalePoint
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_AddCommentOrLikRecognition
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetPointByUserId
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetRecognitionFeed
import com.example.synapse.ui.presentation.utils.Endpoints.User_GetListNotificationByUserId
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@HiltViewModel
class HomeViewModel @Inject constructor(
    private val getPointsbyUserUseCase: GetPointsbyUserUseCase,
    private val getRecognitionfeedUseCase: GetRecognitionFeedUseCase,
    private val getObjectivesdUseCase: GetObjectivesForCollabUseCase,
    private val notifUseCase: NotificationUseCases,
    private val addCommentOrLikeUseCase: AddCommentOrLikeUseCase,
    private val resetPointsUseCase: ResetPointsUseCase,
    private val getUserRemoteUserUseCase: GetRemoteUserUseCase,
) :
    ViewModel(),
    LifecycleObserver {


    private val _reset =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val reset: StateFlow<BaseResult<Boolean,
            String>>
        get() = _reset

    private val _points =
        MutableStateFlow<BaseResult<GetPointsbyUserResponse,
                String>>(BaseResult.Init)
    val points: StateFlow<BaseResult<GetPointsbyUserResponse,
            String>>
        get() = _points


    private val _recognitionfeed =
        MutableStateFlow<BaseResult<ArrayList<Recognition>,
                String>>(BaseResult.Init)
    val recognitionfeed: StateFlow<BaseResult<ArrayList<Recognition>,
            String>>
        get() = _recognitionfeed


    private val _objective =
        MutableStateFlow<BaseResult<ArrayList<Objective>,
                String>>(BaseResult.Init)
    val objective: StateFlow<BaseResult<ArrayList<Objective>,
            String>>
        get() = _objective

    private val _notificationfeed =
        MutableStateFlow<BaseResult<GetListNotificationsReponse,
                String>>(BaseResult.Init)
    val notificationfeed: StateFlow<BaseResult<GetListNotificationsReponse,
            String>>
        get() = _notificationfeed


    private val _likeOrComment =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val likeOrComment: StateFlow<BaseResult<Boolean,
            String>>
        get() = _likeOrComment


    /* fun resetGiveablePoints(resetPointsRequest:ResetPointsRequest){
        viewModelScope.launch {
            resetPointsUseCase.invoke(SynapseApplication.user?.urlBackend!! + Param_ReseatGivebalePoint,
                resetPointsRequest)
                .onStart {
                    _reset.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _reset.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _reset.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _reset.value = it
                        }
                        else -> {}
                    }
                }
        }

    } */

    fun getPoints(userId: String) {
        viewModelScope.launch(Dispatchers.IO) {
            getPointsbyUserUseCase.invoke("http://192.168.1.20:42900/api/" + Recognition_GetPointByUserId,
                userId)
                .onStart {
                    _points.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _points.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _points.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _points.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

    fun getRecognitionFeed(iduser: String) {
        viewModelScope.launch(Dispatchers.IO) {
            getRecognitionfeedUseCase.invoke("http://192.168.1.20:42900/api/Recognition/GetRecognitionFeed",
                iduser)
                .onStart {
                    _recognitionfeed.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _recognitionfeed.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _recognitionfeed.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _recognitionfeed.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

    fun getObjective(idUser: String) {
        viewModelScope.launch(Dispatchers.IO) {
            getObjectivesdUseCase.invoke("http://192.168.1.20:42900/api/" + Param_GetObjectifByIdCollab,
                idUser)
                .onStart {
                    _objective.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _objective.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _objective.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _objective.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

    fun getNotificationFeed(iduser: String) {
        viewModelScope.launch(Dispatchers.IO) {
            notifUseCase.getNotificationbyUser.invoke("http://192.168.1.20:42900/api/" + User_GetListNotificationByUserId,
                iduser)
                .onStart {
                    _notificationfeed.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _notificationfeed.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _notificationfeed.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _notificationfeed.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

   /* fun addOrLikeCommentaire(addCommentOrLikeRecognitionRequest: AddCommentOrLikeRecognitionRequest) {
        viewModelScope.launch {
            addCommentOrLikeUseCase.invoke(SynapseApplication.user?.urlBackend!! + Recognition_AddCommentOrLikRecognition,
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
    } */

    fun getUserFromLocal(
        context: Context,
        onSuccess: (LocalUser) -> Unit,
        onError: () -> Unit,
    ) {
        viewModelScope.launch(Dispatchers.IO) {
            val userId = PreferencesManager.getInstance(context).userID ?: ""
            getUserRemoteUserUseCase.invoke(userId)
                .onStart {
                    // si besoin d'un code avant le début
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            val localUser = it.data.toLocalUser()  // conversion User -> LocalUser
                            SynapseApplication.user = localUser

                            withContext(Dispatchers.Main) {
                                onSuccess.invoke(localUser)
                            }
                        }
                        else -> {
                            withContext(Dispatchers.Main) {
                                onError.invoke()
                            }
                        }
                    }
                }
        }
    }


}
