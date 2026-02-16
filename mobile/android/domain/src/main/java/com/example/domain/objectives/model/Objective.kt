package com.example.domain.objectives.model

import android.os.Parcelable
import com.example.domain.objectives.model.dto.Task
import com.example.domain.objectives.model.dto.UserRec
import com.example.domain.objectives.model.dto.UserSender
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Objective(
    @SerializedName("badge")
    val badge: String? = null,
    @SerializedName("comment")
    val comment: String? = null,
    @SerializedName("deadLine")
    val deadLine: String? = null,
    @SerializedName("description")
    val description: String? = null,
    @SerializedName("id")
    var id: String,
    @SerializedName("isClosed")
    val isClosed: Boolean? = null,
    @SerializedName("libelle")
    val libelle: String? = null,
    @SerializedName("note")
    val note: String? = null,
    @SerializedName("points")
    val points: String? = null,
    @SerializedName("tasks")
    val tasks: List<Task>? = null,
    @SerializedName("userRec")
    val userRec: UserRec? = null,
    @SerializedName("userSender")
    val userSender: UserSender? = null,
    @SerializedName("progression")
    val nbrTasksDone: Int? = null,
    @SerializedName("totaltasks")
    val nbrTotaltasks: Int? = null,
    @SerializedName("percentagetasksDone")
    val percentagetasksDone: Double? = null,
    @SerializedName("nom")
    val nom: String? = null,

    ) : Parcelable