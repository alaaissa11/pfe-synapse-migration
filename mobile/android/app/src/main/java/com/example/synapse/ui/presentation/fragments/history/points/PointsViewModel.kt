package com.example.synapse.ui.presentation.fragments.history.points

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.points.History
import com.example.domain.points.usecase.GetHistoryPointsUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetHistoricPoint
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class PointsViewModel @Inject constructor(
    private val getHistoryPointsfeedUseCase: GetHistoryPointsUseCase,

    ) :
    ViewModel(),
    LifecycleObserver {

    init {

    }

    var _historyfeed =
        MutableStateFlow<BaseResult<ArrayList<History>,
                String>>(BaseResult.Init)
    val historyfeed: StateFlow<BaseResult<ArrayList<History>,
            String>>
        get() = _historyfeed


    fun getHistoryFeed(iduser: String) {
        viewModelScope.launch {
            getHistoryPointsfeedUseCase.invoke("http://192.168.1.20:42900/api/" + Recognition_GetHistoricPoint,
                iduser)
                .onStart {
                    _historyfeed.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _historyfeed.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _historyfeed.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _historyfeed.value = it
                        }
                        else -> {}
                    }
                }
        }
    }


}
