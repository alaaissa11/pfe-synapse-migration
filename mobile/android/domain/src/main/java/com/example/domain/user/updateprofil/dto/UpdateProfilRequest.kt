package com.example.domain.user.updateprofil.dto


import com.google.gson.annotations.SerializedName
import java.io.File

data class UpdateProfilRequest(
    @SerializedName("bio")
    val bio: String? = null,
    @SerializedName("email")
    val email: String? = null,
    @SerializedName("functionId")
    val functionId: String? = null,
    @SerializedName("nom")
    val nom: String? = null,
    @SerializedName("phoneNumber")
    val phoneNumber: String? = null,
    @SerializedName("photoProfile")
    val photoProfile: File? = null,
    @SerializedName("prenom")
    val prenom: String? = null
)