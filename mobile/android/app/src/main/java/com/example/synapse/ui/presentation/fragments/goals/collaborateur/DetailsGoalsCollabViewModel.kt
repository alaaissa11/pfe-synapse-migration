package com.example.synapse.ui.presentation.fragments.goals.collaborateur

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.tasks.model.dto.UpdateTaskRequest
import com.example.domain.tasks.usecase.UpdateStatutTaskUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Param_UpdateStatutObjectif
import com.example.synapse.ui.presentation.utils.Endpoints.Param_UpdateStatutTask
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class DetailsGoalsCollabViewModel @Inject constructor(
    private val updateStatutUseCase: UpdateStatutTaskUseCase,
) :
    ViewModel(),
    LifecycleObserver {


    private val _updateStatutTask =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val updateStatutTask: StateFlow<BaseResult<Boolean,
            String>>
        get() = _updateStatutTask


    fun updateStatutTask(updateTaskRequest: UpdateTaskRequest) {
        viewModelScope.launch {
            updateStatutUseCase.invoke("http://192.168.1.20:42900/api/" + Param_UpdateStatutTask,
                updateTaskRequest)
                .onStart {
                    _updateStatutTask.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _updateStatutTask.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _updateStatutTask.value = it
                        }
                        is BaseResult.ErrorUnknown -> _updateStatutTask
                        else -> {}
                    }
                }
        }
    }


}
