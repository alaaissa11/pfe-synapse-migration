package com.example.synapse.ui.presentation.fragments.splachscreen

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.toLocalUser
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.usecase.GetRemoteUserUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class SplachScreenViewModel @Inject constructor(
    private val getUserRemoteUserUseCase: GetRemoteUserUseCase
) : ViewModel(), LifecycleObserver {

    private var _remoteUser =
        MutableStateFlow<BaseResult<LocalUser,
                String>>(BaseResult.Init)
    val remoteUser: StateFlow<BaseResult<LocalUser,
            String>>
        get() = _remoteUser


    fun getUserFromRemote(userId: String) {
        viewModelScope.launch(Dispatchers.IO) {

            getUserRemoteUserUseCase.invoke(userId)
                .onStart {
                    _remoteUser.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            val localUser = it.data.toLocalUser()  // méthode de conversion à créer
                            _remoteUser.value = BaseResult.Success(localUser)
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _remoteUser.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _remoteUser.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
