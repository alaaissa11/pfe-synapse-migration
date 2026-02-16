package com.example.domain.recognition.model


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class RecognitionType(
    @SerializedName("code")
    val code: String? = null,
    @SerializedName("iconPath")
    val iconPath: String? = null,
    @SerializedName("id")
    val id: String? = null,
    @SerializedName("libelle")
    val libelle: String? = null
) : Parcelable