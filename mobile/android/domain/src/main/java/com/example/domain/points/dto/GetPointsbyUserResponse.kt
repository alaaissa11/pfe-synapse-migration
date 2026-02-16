package com.example.domain.points.dto


import com.google.gson.annotations.SerializedName

data class GetPointsbyUserResponse(
    @SerializedName("collectedPoints")
    val collectedPoints: List<Any>?,
    @SerializedName("collectedPointsSum")
    val collectedPointsSum: Int?,
    @SerializedName("giftedPoints")
    val giftedPoints: List<Any>?,
    @SerializedName("giftedPointsSum")
    val giftedPointsSum: Int?,
    @SerializedName("id")
    val id: String?,
)