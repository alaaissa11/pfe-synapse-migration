package com.example.synapse.ui.presentation.fragments.goals.manager

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.dto.UpdateStatutObjectifRequest
import com.example.domain.objectives.usecase.UpdateStatusObjectifUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Param_UpdateStatutObjectif
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class DetailsGoalManagerViewModel @Inject constructor(
    private val updateStatutObjectifUseCase: UpdateStatusObjectifUseCase,
) :
    ViewModel(),
    LifecycleObserver {


    var _updateStatutObjectif =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val updateStatutObjectif: StateFlow<BaseResult<Boolean,
            String>>
        get() = _updateStatutObjectif


    fun updateStatutObjectif(updateObjectifRequest: UpdateStatutObjectifRequest) {
        viewModelScope.launch {
            updateStatutObjectifUseCase.invoke("http://192.168.1.20:42900/api/" + Param_UpdateStatutObjectif,
                updateObjectifRequest)
                .onStart {
                    _updateStatutObjectif.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _updateStatutObjectif.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _updateStatutObjectif.value = it
                        }
                        is BaseResult.ErrorUnknown -> _updateStatutObjectif
                        else -> {}
                    }
                }
        }
    }


}
