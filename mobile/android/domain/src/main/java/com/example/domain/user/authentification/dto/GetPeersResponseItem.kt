package com.example.domain.user.authentification.dto


import com.example.domain.user.authentification.model.Function
import com.google.gson.annotations.SerializedName

data class GetPeersResponseItem(
    @SerializedName("email")
    val email: String?,
    @SerializedName("function")
    val function: Function?,
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("phoneNumber")
    val phoneNumber: String?,
    @SerializedName("prenom")
    val prenom: String?,
    @SerializedName("role")
    val role: String?,
    @SerializedName("userId")
    val userId: String?,
    @SerializedName("photoProfile")
    val profilePicture: String?
)