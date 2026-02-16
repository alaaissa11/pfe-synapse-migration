package com.example.domain.recognition.model.dto


import com.google.gson.annotations.SerializedName

data class GetRecognitionTypesItem(
    @SerializedName("code")
    val code: String?,
    @SerializedName("iconPath")
    val iconPath: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("libelle")
    val libelle: String?,
    @SerializedName("url")
    val url: String?
)