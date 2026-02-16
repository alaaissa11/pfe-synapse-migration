package com.example.synapse.ui.presentation.fragments.goals.manager.adapters.model

import com.example.domain.skills.model.dto.Task
import com.google.gson.annotations.SerializedName

data class Skill(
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
    var isSelected: Boolean? = false,
    var resId: Int?,
    @SerializedName("iconPath")
    val iconPath: String?,

    )

