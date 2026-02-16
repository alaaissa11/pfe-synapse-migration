package com.example.domain.notifications.model

import com.google.gson.annotations.SerializedName

data class Notification(
    @SerializedName("date")
    val date: String?,
    @SerializedName("description")
    val description: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("seen")
    val seen: Boolean?,
    @SerializedName("type")
    val type: String?,
    @SerializedName("title")
    val title: String? = null,
    @SerializedName("icon")
    val icon: Int? = null
)