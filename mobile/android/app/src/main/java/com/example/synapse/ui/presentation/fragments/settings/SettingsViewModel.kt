package com.example.synapse.ui.presentation.fragments.settings

import android.content.Context
import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.toLocalUser
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.domain.settings.dto.UpdateStatusUserRequest
import com.example.domain.settings.usecase.UpdateStatusUserUseCase
import com.example.domain.user.authentification.usecase.GetRemoteUserUseCase
import com.example.domain.user.authentification.usecase.SaveisLoggedInUseCase
import com.example.synapse.R
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import javax.inject.Inject

@HiltViewModel
class SettingsViewModel @Inject constructor(
    private val getUserRemoteUserUseCase: GetRemoteUserUseCase,
    private val saveisloggedinUseCases: SaveisLoggedInUseCase,
    private val updateStatusUserUseCase: UpdateStatusUserUseCase
) : ViewModel(), LifecycleObserver {

    private var _updateNotification =  MutableStateFlow<BaseResult<Boolean,String>>(BaseResult.Init)

    val updateNotification: StateFlow<BaseResult<Boolean,String>>
        get() = _updateNotification

    fun saveisLoggedin(isloggedIn: Boolean) {
        viewModelScope.launch {
            saveisloggedinUseCases.invoke(isloggedIn)
        }
    }

    fun refreshLocalUser(
        context: Context,
        onSuccess: (LocalUser)->Unit,
        onError : () -> Unit){

        viewModelScope.launch(Dispatchers.IO) {
            val userId = PreferencesManager.getInstance(context).userID ?: ""
            getUserRemoteUserUseCase.invoke(userId)
                .onStart {
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            val localUser = it.data.toLocalUser() // Conversion domaine -> data
                            SynapseApplication.user = localUser

                            withContext(Dispatchers.Main) {
                                onSuccess.invoke(localUser)
                            }
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            withContext(Dispatchers.Main) {
                                onError.invoke()
                            }
                        }
                        is BaseResult.ErrorUnknown -> {
                            withContext(Dispatchers.Main) {
                                onError.invoke()
                            }
                        }
                        else -> {}
                    }
                }
        }
    }

    fun updateNotificationStatus(
        startMute : String,
        endMute : String,
        onSuccess: (Boolean) -> Unit,
        onError: () -> Unit) {

        val updateStatusUserRequest = UpdateStatusUserRequest(
            SynapseApplication.user?.userId,
            startMute,
            endMute
        )

        viewModelScope.launch (Dispatchers.IO){
            updateStatusUserUseCase.invoke("http://192.168.1.20:42900/api/" + Endpoints.User_UpdateStatutUser,
                updateStatusUserRequest)
                .onStart {
                    _updateNotification.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _updateNotification.value = it
                            onSuccess.invoke(it.data)

                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _updateNotification.value = it
                            onError.invoke()
                        }
                        is BaseResult.ErrorUnknown -> {
                            _updateNotification.value = it
                            onError.invoke()
                        }
                        else -> {}
                    }
                }
        }
    }

    fun saveNotificationStatus(context : Context, isActive : Boolean) {
        PreferencesManager.getInstance(context).notificationStatus = isActive
    }

    fun getNotificationStatus(context : Context) =
        PreferencesManager.getInstance(context).notificationStatus

    fun saveDeactivationPeriod(context : Context, position : Int) {
        PreferencesManager.getInstance(context).deactivationPeriod = position
    }

    fun getDeactivationPeriod(context : Context) =
        PreferencesManager.getInstance(context).deactivationPeriod

    fun saveEndMuteDate(context : Context, date : Long) {
        PreferencesManager.getInstance(context).endMuteDate = date
    }

    fun getEndMuteDate(context : Context) =
        PreferencesManager.getInstance(context).endMuteDate

    fun checkDate(context: Context){
        val endMuteDate = getEndMuteDate(context)

        if(endMuteDate < System.currentTimeMillis()){
            saveNotificationStatus(context, true)
            saveDeactivationPeriod(context, -1)
            saveEndMuteDate(context, 0L)
        }
    }
}
