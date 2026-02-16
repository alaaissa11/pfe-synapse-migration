package com.example.domain.objectives.model.dto


import com.google.gson.annotations.SerializedName

data class GetAllObjectivesResponseItem(
    @SerializedName("badge")
    val badge: String?,
    @SerializedName("comment")
    val comment: String?,
    @SerializedName("deadLine")
    val deadLine: String?,
    @SerializedName("description")
    val description: String?,
    @SerializedName("id")
    val id: String,
    @SerializedName("isClosed")
    val isClosed: Boolean?,
    @SerializedName("libelle")
    val libelle: String?,
    @SerializedName("note")
    val note: String?,
    @SerializedName("points")
    val points: String?,
    @SerializedName("tasks")
    val tasks: List<Task>?,
    @SerializedName("userRec")
    val userRec: UserRec?,
    @SerializedName("userSender")
    val userSender: UserSender?,
    @SerializedName("nom")
    val nom: String?
)