package com.example.synapse.ui.presentation.fragments.goals.collaborateur

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.domain.objectives.usecase.GetObjectivesForCollabUseCase
import com.example.domain.objectives.usecase.GetObjectivesForManagerUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Param_GetObjectifByIdCollab
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class ListGoalsCollabViewModel @Inject constructor(
    private val getObjectivesFormanagerUseCase: GetObjectivesForManagerUseCase,
    private val getObjectivesForcollabUseCase: GetObjectivesForCollabUseCase,
) :
    ViewModel(),
    LifecycleObserver {


    var _objectives =
        MutableStateFlow<BaseResult<ArrayList<Objective>,
                String>>(BaseResult.Init)
    val objectives: StateFlow<BaseResult<ArrayList<Objective>,
            String>>
        get() = _objectives

    fun geObjectives(iduser: String) {
        viewModelScope.launch {
            getObjectivesForcollabUseCase.invoke("http://192.168.1.20:42900/api/" + Param_GetObjectifByIdCollab,iduser)
                .onStart {
                    _objectives.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _objectives.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _objectives.value = it
                        }
                        is BaseResult.ErrorUnknown -> _objectives
                        else -> {}
                    }
                }
        }
    }


}
