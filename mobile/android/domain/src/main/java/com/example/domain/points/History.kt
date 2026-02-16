package com.example.domain.points

import com.example.domain.points.dto.Collaborateur
import com.google.gson.annotations.SerializedName

data class History (
    @SerializedName("collaborateur")
    val collaborateur: Collaborateur?,
    @SerializedName("createdDate")
    val createdDate: String?,
    @SerializedName("isReceveid")
    val isReceveid: Boolean?,
    @SerializedName("pointsNumber")
    val pointsNumber: String?
    )