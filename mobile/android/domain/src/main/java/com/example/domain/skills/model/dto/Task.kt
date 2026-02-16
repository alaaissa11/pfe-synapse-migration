package com.example.domain.skills.model.dto


import com.google.gson.annotations.SerializedName

data class Task(
    @SerializedName("description")
    val description: String?,
    @SerializedName("done")
    val done: Boolean?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("points")
    val points: String?
)