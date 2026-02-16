package com.example.synapse.ui.presentation.fragments.goals.manager

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.domain.objectives.usecase.GetObjectivesForCollabUseCase
import com.example.domain.objectives.usecase.GetObjectivesForManagerUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Param_GetObjectifByIdCollab
import com.example.synapse.ui.presentation.utils.Endpoints.Param_GetObjectifByIdManager
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class ListGoalsManagerViewModel @Inject constructor(
    private val getObjectivesFormanagerUseCase: GetObjectivesForManagerUseCase,
    private val getObjectivesForcollabUseCase: GetObjectivesForCollabUseCase,
) :
    ViewModel(),
    LifecycleObserver {


    private val _objectiveManager =
        MutableStateFlow<BaseResult<ArrayList<Objective>,
                String>>(BaseResult.Init)
    val objectiveManager: StateFlow<BaseResult<ArrayList<Objective>,
            String>>
        get() = _objectiveManager

    private val _ownobjectiveManager =
        MutableStateFlow<BaseResult<ArrayList<Objective>,
                String>>(BaseResult.Init)
    val ownobjectiveManager: StateFlow<BaseResult<ArrayList<Objective>,
            String>>
        get() = _ownobjectiveManager

    fun getObjectivesForManager(iduser: String) {
        viewModelScope.launch {
            getObjectivesFormanagerUseCase.invoke("http://192.168.1.20:42900/api/" + Param_GetObjectifByIdManager
                ,iduser)
                .onStart {
                    _objectiveManager.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _objectiveManager.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _objectiveManager.value = it
                        }
                        is BaseResult.ErrorUnknown -> _objectiveManager
                        else -> {}
                    }
                }
        }
    }

    fun getOwnObjectivesForManager(iduser: String) {
        viewModelScope.launch {
            getObjectivesForcollabUseCase.invoke("http://192.168.1.20:42900/api/" + Param_GetObjectifByIdCollab,
                iduser)
                .onStart {
                    _ownobjectiveManager.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _ownobjectiveManager.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _ownobjectiveManager.value = it
                        }
                        is BaseResult.ErrorUnknown -> _ownobjectiveManager
                        else -> {}
                    }
                }
        }
    }


}
