package com.example.domain.user.authentification.model


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class User(
    @SerializedName("bio")
    val bio: String?,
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
    @SerializedName("photoProfile")
    val profilePicture: String?,
    @SerializedName("role")
    val role: String?,
    @SerializedName("userId")
    val userId: String?
) : Parcelable {


}
