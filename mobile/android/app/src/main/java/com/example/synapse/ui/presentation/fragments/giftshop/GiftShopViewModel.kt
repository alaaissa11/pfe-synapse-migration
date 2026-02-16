package com.example.synapse.ui.presentation.fragments.giftshop

import androidx.lifecycle.Lifecycle
import androidx.lifecycle.ViewModel
import androidx.lifecycle.repeatOnLifecycle
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.GiftShopResponse
import com.example.domain.giftshop.usecase.GiftShopUseCases
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.GiftShop_DemandeGift
import com.example.synapse.ui.presentation.utils.Endpoints.GiftShop_GetListGiftFiltred
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import okhttp3.OkHttpClient
import okhttp3.Request
import javax.inject.Inject

@HiltViewModel
class GiftShopViewModel @Inject constructor(private val giftShopUseCases: GiftShopUseCases) :
    ViewModel() {

    var _giftList =
        MutableStateFlow<BaseResult<ArrayList<GiftShopResponse>,
                String>>(BaseResult.Init)
    val giftList: StateFlow<BaseResult<ArrayList<GiftShopResponse>,
            String>>
        get() = _giftList

    var _demandGift =
        MutableStateFlow<BaseResult<Boolean,
                String>>(BaseResult.Init)
    val demandGift: StateFlow<BaseResult<Boolean,
            String>>
        get() = _demandGift

    fun getListGift() {
        viewModelScope.launch {
            giftShopUseCases.getListGiftUseCase("http://192.168.1.20:42900/api/" + GiftShop_GetListGiftFiltred)
                .onStart {
                    _giftList.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _giftList.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _giftList.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _giftList.value = it
                        }
                        else -> {}
                    }
                }
        }
    }
    fun getPoints(
        userId: String,
        lifecycle: Lifecycle,
        onResult: (BaseResult<Int, String>) -> Unit
    ) {
        viewModelScope.launch(Dispatchers.IO) {
            lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
                try {
                    withContext(Dispatchers.Main) {
                        onResult(BaseResult.Loading)
                    }
                    val url = "http://192.168.1.20:42900/api/Recognition/$userId"

                    val client = OkHttpClient()
                    val request = Request.Builder()
                        .url(url)
                        .get()
                        .build()

                    val response = client.newCall(request).execute()
                    if (response.isSuccessful) {
                        val bodyString = response.body?.string()
                        // Supposons que le backend retourne directement un int en JSON ou juste un nombre
                        // Si c’est un int brut, tu peux parser comme ça :
                        val points = bodyString?.toIntOrNull() ?: 0

                        withContext(Dispatchers.Main) {
                            onResult(BaseResult.Success(points))
                        }
                    } else {
                        withContext(Dispatchers.Main) {
                            onResult(BaseResult.ErrorUnknown("Error ${response.code}"))
                        }
                    }
                } catch (e: Exception) {
                    withContext(Dispatchers.Main) {
                        onResult(BaseResult.ErrorUnknown(e.localizedMessage ?: "Unknown error"))
                    }
                }
            }
        }
    }

    fun demandGift(userId: String, giftId: String, quantity: String) {
        viewModelScope.launch {
            giftShopUseCases.demandGiftUseCase("http://192.168.1.20:42900/api/" + GiftShop_DemandeGift
                ,userId, giftId, quantity)
                .onStart {
                    _demandGift.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _demandGift.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _demandGift.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _demandGift.value = it
                        }
                        else -> {}
                    }
                }
        }
    }
}
