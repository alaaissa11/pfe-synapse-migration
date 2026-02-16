package com.example.domain.giftshop.repository

import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.Gift
import com.example.domain.giftshop.dto.GiftShopResponse
import kotlinx.coroutines.flow.Flow

interface GiftShopRepository {
    suspend fun getListGift(url: String)
            : Flow<BaseResult<ArrayList<GiftShopResponse>, String>>

    suspend fun demandGift(url: String, userId: String, giftId: String, quantity: String)
            : Flow<BaseResult<Boolean, String>>

    suspend fun getHistoryGifts(url: String, userId: String)
            : Flow<BaseResult<ArrayList<Gift>, String>>
}