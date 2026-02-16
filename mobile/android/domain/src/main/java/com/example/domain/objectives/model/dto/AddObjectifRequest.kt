package com.example.domain.objectives.model.dto


import com.google.gson.annotations.SerializedName

data class AddObjectifRequest(
    @SerializedName("badge")
    val badge: Boolean?,
    @SerializedName("comment")
    val comment: String?,
    @SerializedName("deadLine")
    val deadLine: String?,
    @SerializedName("isClosed")
    val isClosed: Boolean?,
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("note")
    val note: String?,
    @SerializedName("points")
    val points: String?,
    @SerializedName("taskIds")
    val taskIds: List<String>?,
    @SerializedName("userId")
    val userId: String?,
    @SerializedName("userSenderId")
    val userSenderId: String?
)