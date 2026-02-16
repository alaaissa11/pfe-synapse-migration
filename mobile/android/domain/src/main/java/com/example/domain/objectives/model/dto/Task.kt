package com.example.domain.objectives.model.dto


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Task(
    @SerializedName("description")
    val description: String?,
    @SerializedName("done")
    val done: Boolean?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("points")
    val points: String?
) : Parcelable