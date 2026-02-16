package com.example.synapse.ui.presentation.fragments.signin

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.toLocalUser
import com.example.data.authentification.local.todomainUser
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.AddFCMTokenRequest
import com.example.domain.user.authentification.usecase.*
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class ChooseTenantViewModel @Inject constructor(
    private val saveisLoggedInUseCases: SaveisLoggedInUseCase,
    private val saveTokenUseCases: SaveTokenUseCase,
    private val getTokenUseCases: GetTokenUseCase,
    private val addFCMUseCases: AddFCMTokenUseCase,
    private val saveUserInLocalUseCase: SaveUserInLocalUseCase,
    private val saveUserIdUseCase: SaveuserIdUseCase,
    private val getUserIdUseCase: GetUserIdUseCase,
    private val getUserLocalUseCase: GetLocalUserUseCase
) : ViewModel(), LifecycleObserver {

    private val _token = MutableStateFlow("")
    val token: StateFlow<String> get() = _token

    private val _userId = MutableStateFlow("")
    val userId: StateFlow<String> get() = _userId

    private val _fcmToken = MutableStateFlow<BaseResult<Boolean, String>>(BaseResult.Init)
    val fcmToken: StateFlow<BaseResult<Boolean, String>> get() = _fcmToken

    private val _localUser = MutableStateFlow(LocalUser())
    val localUser: StateFlow<LocalUser> get() = _localUser

    fun getUserFromLocal() {
        viewModelScope.launch {
            val user = getUserLocalUseCase.invoke()
            _localUser.value = user.toLocalUser()
        }
    }

    fun saveUserInLocal(localUser: LocalUser) {
        viewModelScope.launch {
            saveUserInLocalUseCase.invoke(localUser.todomainUser())
        }
    }

    fun saveUserId(userId: String) {
        viewModelScope.launch {
            saveUserIdUseCase.invoke(userId)
        }
    }

    fun getUserId() {
        viewModelScope.launch {
            getUserIdUseCase.execute().collect {
                _userId.value = it
            }
        }
    }

    fun saveIsLoggedIn(isLoggedIn: Boolean) {
        viewModelScope.launch {
            saveisLoggedInUseCases.invoke(isLoggedIn)
        }
    }

    fun getToken() {
        viewModelScope.launch {
            getTokenUseCases.execute().collect {
                _token.value = it
            }
        }
    }

    fun addFCMToken(addFCMTokenRequest: AddFCMTokenRequest) {
        viewModelScope.launch {
            addFCMUseCases.invoke(addFCMTokenRequest)
                .onStart {
                    _fcmToken.value = BaseResult.Loading
                }
                .collect {
                    _fcmToken.value = when (it) {
                        is BaseResult.Success -> it
                        is BaseResult.ErrorWrongEntry -> it
                        is BaseResult.ErrorUnknown -> it
                        else -> _fcmToken.value
                    }
                }
        }
    }

    fun setFCMToken() {
        viewModelScope.launch {
            saveTokenUseCases.invoke("")
        }
    }
}
