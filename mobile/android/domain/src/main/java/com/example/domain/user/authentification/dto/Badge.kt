package com.example.domain.user.authentification.dto

import com.google.gson.annotations.SerializedName

data class Badge(
    @SerializedName("icon")
    val icon: String?
)
