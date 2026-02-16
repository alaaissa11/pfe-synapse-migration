package com.example.synapse.ui.presentation.fragments.notifications

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.notifications.model.dto.GetListNotificationsReponse
import com.example.domain.notifications.usecase.NotificationUseCases
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.User_GetListNotificationByUserId
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class NotificationsViewModel @Inject constructor(
    private val notificationUseCase: NotificationUseCases
) :
    ViewModel(),
    LifecycleObserver {

    private val _notificationfeed =
        MutableStateFlow<BaseResult<GetListNotificationsReponse,
                String>>(BaseResult.Init)
    val notificationfeed: StateFlow<BaseResult<GetListNotificationsReponse,
            String>>
        get() = _notificationfeed

    fun getNotificationFeed(iduser: String) {
        viewModelScope.launch(Dispatchers.IO) {
            notificationUseCase.getNotificationbyUser.invoke("http://192.168.1.20:42900/api/" + User_GetListNotificationByUserId,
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


}
