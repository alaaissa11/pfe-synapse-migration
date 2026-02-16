package com.example.domain.objectives.model.dto


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize


@Parcelize
data class UserSender(
    @SerializedName("department")
    val department: String?,
    @SerializedName("function")
    val function: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("prenom")
    val prenom: String?
) : Parcelable