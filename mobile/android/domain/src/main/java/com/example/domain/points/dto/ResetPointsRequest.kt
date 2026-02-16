package com.example.domain.points.dto

import com.google.gson.annotations.SerializedName

data class ResetPointsRequest (
    @SerializedName("userId")
    val userId: String,
        )