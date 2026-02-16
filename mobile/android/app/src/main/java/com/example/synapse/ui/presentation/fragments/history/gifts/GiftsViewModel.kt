package com.example.synapse.ui.presentation.fragments.history.gifts

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.Gift
import com.example.domain.giftshop.usecase.GetHistoryGiftUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.GiftShop_GetListDemandeValiderByUserId
import com.example.synapse.ui.presentation.utils.Endpoints.Recognition_GetHistoricPoint
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class GiftsViewModel @Inject constructor(
    private val getHistoryPointshistoryUseCase: GetHistoryGiftUseCase,

    ) :
    ViewModel(),
    LifecycleObserver {

    init {
        SynapseApplication.user?.userId?.let {
            getHistoryFeed(it)
        }
    }

    private val _historygift =
        MutableStateFlow<BaseResult<ArrayList<Gift>,
                String>>(BaseResult.Init)
    val historygift: StateFlow<BaseResult<ArrayList<Gift>,
            String>>
        get() = _historygift


    fun getHistoryFeed(iduser: String) {
        viewModelScope.launch {
            getHistoryPointshistoryUseCase.invoke("http://192.168.1.20:42900/api/" + GiftShop_GetListDemandeValiderByUserId,
                iduser)
                .onStart {
                    _historygift.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _historygift.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _historygift.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _historygift.value = it
                        }
                        else -> {}
                    }
                }
        }
    }


}
