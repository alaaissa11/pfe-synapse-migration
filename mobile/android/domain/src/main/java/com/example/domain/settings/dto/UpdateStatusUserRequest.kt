package com.example.domain.settings.dto


import com.google.gson.annotations.SerializedName

data class UpdateStatusUserRequest(
    @SerializedName("userId")
    val userId: String? = null,
    @SerializedName("startMute")
    val startMute: String? = null,
    @SerializedName("endMute")
    val endMute: String? = null
)