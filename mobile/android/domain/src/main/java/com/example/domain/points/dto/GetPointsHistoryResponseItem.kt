package com.example.domain.points.dto


import com.google.gson.annotations.SerializedName

data class GetPointsHistoryResponseItem(
    @SerializedName("collaborateur")
    val collaborateur: Collaborateur?,
    @SerializedName("createdDate")
    val createdDate: String?,
    @SerializedName("isReceveid")
    val isReceveid: Boolean?,
    @SerializedName("pointsNumber")
    val pointsNumber: String?
)