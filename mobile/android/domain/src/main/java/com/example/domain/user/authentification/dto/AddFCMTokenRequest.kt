package com.example.domain.user.authentification.dto


import com.google.gson.annotations.SerializedName

data class AddFCMTokenRequest(
    @SerializedName("token")
    val token: String?,
    @SerializedName("userId")
    val userId: String?
)