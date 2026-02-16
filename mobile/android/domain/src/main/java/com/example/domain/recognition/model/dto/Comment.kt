package com.example.domain.recognition.model.dto


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Comment(
    @SerializedName("date")
    val date: String?,
    @SerializedName("code")
    val code: String?,
    @SerializedName("comment")
    val comment: String?,
    @SerializedName("libelle")
    val libelle: String?,
    @SerializedName("pictureUrl")
    val pictureUrl: String? = null,
    @SerializedName("nom")
    val nom: String? = null,
    @SerializedName("prenom")
    val prenom: String? = null
) : Parcelable