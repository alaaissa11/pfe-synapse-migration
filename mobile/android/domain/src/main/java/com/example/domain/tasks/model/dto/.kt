package com.example.domain.tasks.model.dto


import com.google.gson.annotations.SerializedName

data class UpdateRequestItem(
    @SerializedName("idObjectif")
    val idObjectif: String?,
    @SerializedName("idTask")
    val idTask: String?,
    @SerializedName("statut")
    val statut: Boolean?
)