package com.example.domain.points.dto


import com.google.gson.annotations.SerializedName

data class Collaborateur(
    @SerializedName("date")
    val date: String?,
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("pathPhoto")
    val pathPhoto: Any?,
    @SerializedName("prenom")
    val prenom: String?,
    @SerializedName("userId")
    val userId: String?
)