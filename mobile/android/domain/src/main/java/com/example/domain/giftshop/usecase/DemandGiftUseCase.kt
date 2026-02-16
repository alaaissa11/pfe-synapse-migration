package com.example.domain.giftshop.usecase

import com.example.domain.common.BaseResult
import com.example.domain.giftshop.repository.GiftShopRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject

class DemandGiftUseCase @Inject constructor(private val giftshopRepository: GiftShopRepository) {
    suspend operator fun invoke(
        url: String,
        userId: String,
        giftId: String,
        quantity: String
    ): Flow<BaseResult<Boolean, String>> {
        return giftshopRepository.demandGift(url,userId, giftId, quantity)
    }
}