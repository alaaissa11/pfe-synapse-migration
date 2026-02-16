package com.example.synapse.ui.presentation.fragments.forgotpassword

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.user.forgotpassword.dto.ForgotPasswordRequest
import com.example.domain.user.forgotpassword.usecase.ForgotPasswordUseCase
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject


@HiltViewModel
class ForgetPasswordViewModel @Inject constructor(
    private val forgotPasswordUseCase: ForgotPasswordUseCase
) :
    ViewModel(),
    LifecycleObserver {
    private val _emailoutel = MutableStateFlow("")
    private val _motdepasse = MutableStateFlow("")
    private val _forgotpwd =
        MutableStateFlow<BaseResult<String,
                String>>(BaseResult.Init)
    val forgotpwd: StateFlow<BaseResult<String,
            String>>
        get() = _forgotpwd

    fun forgotPassword(forgotPasswordUsequest: ForgotPasswordRequest) {
        viewModelScope.launch {
            forgotPasswordUseCase.invoke(forgotPasswordUsequest)
                .onStart {
                    _forgotpwd.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _forgotpwd.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _forgotpwd.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _forgotpwd.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
