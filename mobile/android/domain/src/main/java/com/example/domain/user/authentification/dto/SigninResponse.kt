package com.example.domain.user.authentification.dto


import com.example.domain.user.authentification.model.User
import com.google.gson.annotations.SerializedName

data class  SigninResponse(
    @SerializedName("firstLogin")
    val firstLogin: Boolean,
    @SerializedName("token")
    val token: String,
    @SerializedName("user")
    val user: User,
    @SerializedName("listCompany")
    val listCompany: List<Company>? = null
)