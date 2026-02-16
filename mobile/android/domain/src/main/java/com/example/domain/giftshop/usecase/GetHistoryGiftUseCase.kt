package com.example.domain.giftshop.usecase

import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.Gift
import com.example.domain.giftshop.repository.GiftShopRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject

class GetHistoryGiftUseCase @Inject constructor(private val giftshopRepository: GiftShopRepository) {
    suspend operator fun invoke(url: String, idUser:String): Flow<BaseResult<ArrayList<Gift>, String>> {
        return giftshopRepository.getHistoryGifts(url, idUser)
    }
}