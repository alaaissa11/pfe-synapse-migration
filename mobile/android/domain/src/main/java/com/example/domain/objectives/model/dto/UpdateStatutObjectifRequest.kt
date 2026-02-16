package com.example.domain.objectives.model.dto


import com.google.gson.annotations.SerializedName

data class UpdateStatutObjectifRequest(
    @SerializedName("id")
    val id: String?,
    @SerializedName("isClosed")
    val isClosed: Boolean?,
    @SerializedName("recompense")
    val recompense: Boolean?
)