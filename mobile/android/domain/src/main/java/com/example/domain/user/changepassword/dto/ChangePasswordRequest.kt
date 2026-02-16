package com.example.domain.user.changepassword.dto


import com.google.gson.annotations.SerializedName

data class ChangePasswordRequest(
    @SerializedName("emailUser")
    val emailUser: String?,
    @SerializedName("genCode")
    val genCode: String? = null,
    @SerializedName("newPassword")
    val newPassword: String?,
    @SerializedName("defaultPassword")
    val defaultPassword: Boolean? = false
)