package com.example.domain.user.authentification.dto

import com.example.domain.user.authentification.model.User
import com.google.gson.annotations.SerializedName

data class UserModel(
    @SerializedName("firstLogin")
    val firstLogin: Boolean? = false,
    @SerializedName("token")
    val token: String?,
    @SerializedName("user")
    val user: User?
)
