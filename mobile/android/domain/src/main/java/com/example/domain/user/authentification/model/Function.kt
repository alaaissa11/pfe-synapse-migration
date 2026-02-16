package com.example.domain.user.authentification.model


import android.os.Parcelable
import androidx.room.TypeConverters
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize
import kotlin.Function

@Parcelize
data class Function(
    @SerializedName("department")
    val department: Department?=null,
    @SerializedName("description")
    val description: String?=null,
    @SerializedName("id")
    val id: String?=null,
    @SerializedName("responsabilityLevel")
    val responsabilityLevel: String?=null
) : Parcelable