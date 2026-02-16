package com.example.domain.recognition.model.dto


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize


@Parcelize
data class RecognitionType(
    @SerializedName("code")
    val code: String?,
    @SerializedName("iconPath")
    val iconPath: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("libelle")
    val libelle: String?
) : Parcelable