package com.example.synapse.ui.presentation.fragments.recognition

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.GetAllUsersResponse
import com.example.domain.recognition.model.dto.GetRecentlyRecognizedResponse
import com.example.domain.recognition.usecase.GetAllUsersUseCase
import com.example.domain.recognition.usecase.GetRecentlyRecognizedUseCase
import com.example.domain.user.authentification.dto.GetPeersResponse
import com.example.domain.user.authentification.usecase.AuthentificationUseCases
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetListRecentlyRecognized
import com.example.synapse.ui.presentation.utils.Endpoints.User_GetAllUsers
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class RecognitionStepOneViewModel @Inject constructor(
    private val authentificationusecase: AuthentificationUseCases,
    private val getAllUsersUseCase: GetAllUsersUseCase,
    private val getRecentlyRecognizedUseCase: GetRecentlyRecognizedUseCase
) :
    ViewModel(),
    LifecycleObserver {
    private val _emailoutel = MutableStateFlow("")
    private val _motdepasse = MutableStateFlow("")

    init {

    }

    private val _listofpeers =
        MutableStateFlow<BaseResult<GetPeersResponse,
                String>>(BaseResult.Init)
    val listofpeers: StateFlow<BaseResult<GetPeersResponse,
            String>>
        get() = _listofpeers

    var _allUsers =
        MutableStateFlow<BaseResult<GetAllUsersResponse,
                String>>(BaseResult.Init)
    val allUsers: StateFlow<BaseResult<GetAllUsersResponse,
            String>>
        get() = _allUsers

    var _recentlyRecognized =
        MutableStateFlow<BaseResult<GetRecentlyRecognizedResponse,
                String>>(BaseResult.Init)
    val recentlyRecognized: StateFlow<BaseResult<GetRecentlyRecognizedResponse,
            String>>
        get() = _recentlyRecognized

    fun getListOfPeers(Id: String) {
        viewModelScope.launch(Dispatchers.IO) {
            authentificationusecase.getPeersUseCase.invoke(SynapseApplication.user?.urlBackend!!, Id)
                .onStart {
                    _listofpeers.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _listofpeers.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _listofpeers.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _listofpeers.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

    fun getAllUsers() {
        viewModelScope.launch(Dispatchers.IO) {
            getAllUsersUseCase.invoke("http://192.168.1.20:42900/api/" + User_GetAllUsers )
                .onStart {
                    _allUsers.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _allUsers.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _allUsers.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _allUsers.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

    fun getRecentlyRecognized() {
        viewModelScope.launch(Dispatchers.IO) {
            getRecentlyRecognizedUseCase.invoke("http://192.168.1.20:42900/api/" + Recognition_GetListRecentlyRecognized )
                .onStart {
                    _recentlyRecognized.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _recentlyRecognized.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _recentlyRecognized.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _recentlyRecognized.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
