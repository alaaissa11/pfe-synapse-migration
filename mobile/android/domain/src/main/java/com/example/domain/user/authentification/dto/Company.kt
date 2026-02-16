package com.example.domain.user.authentification.dto

import com.example.domain.user.authentification.model.User
import com.google.gson.annotations.SerializedName

data class Company(
    @SerializedName("organizationId")
    val organizationId: String?,
    @SerializedName("name")
    val name: String?,
    @SerializedName("nameSpace")
    val nameSpace: String?,
    @SerializedName("logo")
    val logo: String?,
    @SerializedName("url")
    val url: String?,
    @SerializedName("urlBackend")
    val urlBackend: String?,
    @SerializedName("tenantUserId")
    val tenantUserId: String?,
    @SerializedName("user")
    val user: User?,
    @SerializedName("token")
    val token: String?,
    var isSelected: Boolean = false

)
