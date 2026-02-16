package com.example.synapse.ui.presentation.fragments.forgotpassword

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.user.changepassword.dto.ChangePasswordRequest
import com.example.domain.user.changepassword.usecase.ChangePasswordUseCase
import com.example.synapse.ui.presentation.utils.MIN_PASSWORD
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class NewPasswordViewModel @Inject constructor(
    private val changePasswordUseCase: ChangePasswordUseCase
) :
    ViewModel(),
    LifecycleObserver {
    private val _passwordone = MutableStateFlow("")
    private val _passwortwo = MutableStateFlow("")
    private val _changepassword =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val changepassword: StateFlow<BaseResult<Boolean,
            String>>
        get() = _changepassword


    val isSubmitEnabled: Flow<Boolean> =
        combine(_passwordone, _passwortwo) { passwordone, passwordtwo ->

            val isPasswordCorrect = passwordone.length > MIN_PASSWORD
            val passwordsMatch = passwordone == passwordtwo
            val mailandpassword = passwordsMatch && isPasswordCorrect

            return@combine mailandpassword
        }

    fun setpasswordone(passwordone: String) {
        _passwordone.value = passwordone.trim()
    }

    fun setpasswordtwo(passwordtwo: String) {
        _passwortwo.value = passwordtwo.trim()
    }

    fun changePassword(changePasswordUsequest: ChangePasswordRequest) {
        viewModelScope.launch {
            changePasswordUseCase.invoke(changePasswordUsequest)
                .onStart {
                    _changepassword.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _changepassword.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _changepassword.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _changepassword.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
