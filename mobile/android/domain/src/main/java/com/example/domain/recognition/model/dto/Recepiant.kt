package com.example.domain.recognition.model.dto


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Recepiant(
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("prenom")
    val prenom: String?,
    @SerializedName("urlPhotoProfile")
    val urlPhotoProfile: String?,
    @SerializedName("userId")
    val userId: String?,
    @SerializedName("function")
    val function: String?
) : Parcelable