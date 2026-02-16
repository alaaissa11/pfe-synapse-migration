package com.example.domain.tasks.model.dto


import com.google.gson.annotations.SerializedName

data class UpdateTaskRequest(
    @SerializedName("list")
    val list: List<UpdateRequestItem>?
)