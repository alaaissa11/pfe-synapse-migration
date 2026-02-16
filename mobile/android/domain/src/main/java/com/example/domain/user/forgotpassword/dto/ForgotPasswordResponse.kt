package com.example.domain.user.forgotpassword.dto

import com.google.gson.annotations.SerializedName

data class ForgotPasswordResponse(
    @SerializedName("token")
    val token: String?,
)
