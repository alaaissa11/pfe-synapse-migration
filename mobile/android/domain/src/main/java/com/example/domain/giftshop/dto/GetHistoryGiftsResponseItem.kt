package com.example.domain.giftshop.dto


import com.google.gson.annotations.SerializedName

data class GetHistoryGiftsResponseItem(
    @SerializedName("dateValidation")
    val dateValidation: String?,
    @SerializedName("gift")
    val gift: String?,
    @SerializedName("idHistorique")
    val idHistorique: String?,
    @SerializedName("nbrePoints")
    val nbrePoints: Int?,
    @SerializedName("quantity")
    val quantity: String?
)