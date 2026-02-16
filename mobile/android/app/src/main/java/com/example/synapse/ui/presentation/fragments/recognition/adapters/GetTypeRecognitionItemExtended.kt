package com.example.synapse.ui.presentation.fragments.recognition.adapters

import com.google.gson.annotations.SerializedName

data class GetTypeRecognitionItemExtended(
    @SerializedName("code")
    val code: String?,
    @SerializedName("iconPath")
    val iconPath: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("libelle")
    val libelle: String?,
    val resid: Int?,
    var isSelected: Boolean?,
    @SerializedName("url")
    val url: String?,
)
