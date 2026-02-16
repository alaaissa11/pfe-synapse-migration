package com.example.domain.recognition.model


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Function(
    @SerializedName("department")
    val department: Department?,
    @SerializedName("description")
    val description: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("responsabilityLevel")
    val responsabilityLevel: String?
) : Parcelable