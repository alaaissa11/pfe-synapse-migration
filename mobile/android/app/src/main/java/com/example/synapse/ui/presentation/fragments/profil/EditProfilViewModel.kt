package com.example.synapse.ui.presentation.fragments.profil

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.authentification.local.LocalUser
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.model.User
import com.example.domain.user.authentification.usecase.SaveUserInLocalUseCase
import com.example.domain.user.updateprofil.dto.UpdateProfilRequest
import com.example.domain.user.updateprofil.dto.UpdateProfilResponse
import com.example.domain.user.updateprofil.usecase.UpdateProfilUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.User_UpdateUser
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class EditProfilViewModel @Inject constructor(
    private val saveUserInLocalUseCase: SaveUserInLocalUseCase,
    private val updateProfilUseCase: UpdateProfilUseCase
) :
    ViewModel(),
    LifecycleObserver {
    private val _updateprofil =
        MutableStateFlow<BaseResult<UpdateProfilResponse,
                String>>(BaseResult.Init)
    val updateprofil: StateFlow<BaseResult<UpdateProfilResponse,
            String>>
        get() = _updateprofil

    fun saveUserInLocal(user: User){
        viewModelScope.launch {
            saveUserInLocalUseCase.invoke(user)
        }
    }

    fun updateProfil(updateprofilRequest: UpdateProfilRequest) {
        viewModelScope.launch {
            updateProfilUseCase.invoke(
                "http://192.168.1.20:42900/api/" + User_UpdateUser,
                SynapseApplication.user?.userId!!,
                updateprofilRequest)
                .onStart {
                    _updateprofil.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _updateprofil.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _updateprofil.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _updateprofil.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
