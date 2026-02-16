package com.example.domain.skills.model.dto


import com.google.gson.annotations.SerializedName

data class GetAllSkillsResponseItem(
    @SerializedName("description")
    val description: String?,
    @SerializedName("icon")
    val icon: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("tasks")
    val tasks: List<Task>?,
    @SerializedName("titre")
    val titre: String?,
    @SerializedName("iconPath")
    val iconPath: String?
)