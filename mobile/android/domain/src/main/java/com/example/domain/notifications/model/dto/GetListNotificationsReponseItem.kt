package com.example.domain.notifications.model.dto


import com.google.gson.annotations.SerializedName

data class GetListNotificationsReponseItem(
    @SerializedName("date")
    val date: String?,
    @SerializedName("description")
    val description: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("seen")
    val seen: Boolean?,
    @SerializedName("type")
    val type: String?
)