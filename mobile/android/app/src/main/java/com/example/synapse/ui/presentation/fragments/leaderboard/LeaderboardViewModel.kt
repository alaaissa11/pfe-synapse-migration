package com.example.synapse.ui.presentation.fragments.leaderboard

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import com.example.domain.leaderboard.usecase.LeaderboardUseCases
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetTopAppreciated
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetTopGenerous
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class LeaderboardViewModel @Inject constructor(
    private val leaderboardUseCases: LeaderboardUseCases
) : ViewModel(), LifecycleObserver {

    var _appreciated =
        MutableStateFlow<BaseResult<LeaderboardResponse,
                String>>(BaseResult.Init)
    val appreciated: StateFlow<BaseResult<LeaderboardResponse,
            String>>
        get() = _appreciated

    var _generous =
        MutableStateFlow<BaseResult<LeaderboardResponse,
                String>>(BaseResult.Init)
    val generous: StateFlow<BaseResult<LeaderboardResponse,
            String>>
        get() = _generous

    var itemsAppreciated: LeaderboardResponse? = null
    var itemsGenerous: LeaderboardResponse? = null


    fun getTopAppreciated(month: Int, year: Int) {
        viewModelScope.launch {
            leaderboardUseCases.getTopAppreciatedUseCase("http://192.168.1.20:42900/api/" + Recognition_GetTopAppreciated,
                month, year)
                .onStart {
                    _appreciated.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _appreciated.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _appreciated.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _appreciated.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

    fun getTopGenerous(month: Int, year: Int) {
        viewModelScope.launch {
            leaderboardUseCases.getTopGenerousUseCase("http://192.168.1.20:42900/api/" + Recognition_GetTopGenerous,
                month, year)
                .onStart {
                    _generous.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _generous.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _generous.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _generous.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
