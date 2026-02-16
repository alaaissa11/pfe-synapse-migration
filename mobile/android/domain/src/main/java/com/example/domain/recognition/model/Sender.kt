package com.example.domain.recognition.model


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Sender(
    @SerializedName("bio")
    val bio: String?,
    @SerializedName("email")
    val email: String?,
    @SerializedName("function")
    val function: Function?,
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("pathPhoto")
    val pathPhoto: String?,
    @SerializedName("phoneNumber")
    val phoneNumber: String?,
    @SerializedName("prenom")
    val prenom: String?,
    @SerializedName("userId")
    val userId: String?
) : Parcelable