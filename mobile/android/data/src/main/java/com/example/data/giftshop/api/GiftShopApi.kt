package com.example.data.giftshop.api

import com.example.domain.giftshop.dto.GetHistoryGiftsResponse
import com.example.domain.giftshop.dto.GiftShopResponse
import retrofit2.Response
import retrofit2.http.GET
import retrofit2.http.POST
import retrofit2.http.Query
import retrofit2.http.Url

interface GiftShopApi {

    @GET
    suspend fun getListGift(
        @Url url: String
    ): Response<ArrayList<GiftShopResponse>>

    @POST
    suspend fun demandeGift(
        @Url url: String,
        @Query("userId") userId: String,
        @Query("giftId") giftId: String,
        @Query("quantity") quantity: String,
    ): Response<Boolean>
    @GET
    suspend fun getHistoryGifts(
        @Url url: String,
        @Query("UserId") userId: String,
    ): Response<GetHistoryGiftsResponse>

}