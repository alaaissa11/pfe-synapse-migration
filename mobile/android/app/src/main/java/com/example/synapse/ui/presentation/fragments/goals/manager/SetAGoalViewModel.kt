package com.example.synapse.ui.presentation.fragments.goals.manager

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.dto.AddObjectifRequest
import com.example.domain.objectives.usecase.AddObjectifUseCase
import com.example.domain.skills.model.dto.GetAllSkillsResponse
import com.example.domain.skills.usecases.GetAllSkillsUseCase
import com.example.domain.user.authentification.dto.GetPeersResponse
import com.example.domain.user.authentification.usecase.AuthentificationUseCases
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.GetAllPeers
import com.example.synapse.ui.presentation.utils.Endpoints.Param_AddObjectif
import com.example.synapse.ui.presentation.utils.Endpoints.Skill_GetAllSkill
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class SetAGoalViewModel @Inject constructor(
    private val authentificationusecase: AuthentificationUseCases,
    private val getAllSkillsUseCase: GetAllSkillsUseCase,
    private val addObjectifUseCase: AddObjectifUseCase,

    ) :
    ViewModel(),
    LifecycleObserver {
    private val _listofpeers =
        MutableStateFlow<BaseResult<GetPeersResponse,
                String>>(BaseResult.Init)
    val listofpeers: StateFlow<BaseResult<GetPeersResponse,
            String>>
        get() = _listofpeers

    private val _skillypes =
        MutableStateFlow<BaseResult<GetAllSkillsResponse,
                String>>(BaseResult.Init)
    val skillypes: StateFlow<BaseResult<GetAllSkillsResponse,
            String>>
        get() = _skillypes


    var _addObjectif =
        MutableStateFlow<BaseResult<String,
                String>>(BaseResult.Init)
    val addObjectif: StateFlow<BaseResult<String,
            String>>
        get() = _addObjectif


    fun getRecognitionTypes() {
        viewModelScope.launch {
            getAllSkillsUseCase.invoke("http://192.168.1.20:42900/api/" + Skill_GetAllSkill)
                .onStart {
                    _skillypes.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _skillypes.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _skillypes.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _skillypes.value = it
                        }
                        else -> {}
                    }
                }
        }
    }


    fun getListOfPeers(Id: String) {
        viewModelScope.launch(Dispatchers.IO) {
            authentificationusecase.getPeersUseCase.invoke("http://192.168.1.20:42900/api/" + GetAllPeers,
                Id)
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

    fun addObjectif(addObjectifRequest: AddObjectifRequest) {
        viewModelScope.launch {
            addObjectifUseCase.invoke("http://192.168.1.20:42900/api/" + Param_AddObjectif,
                addObjectifRequest)
                .onStart {
                    _addObjectif.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _addObjectif.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _addObjectif.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _addObjectif.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
