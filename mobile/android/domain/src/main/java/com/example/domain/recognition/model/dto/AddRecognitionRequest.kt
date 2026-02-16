package com.example.domain.recognition.model.dto


import android.os.Parcelable
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize
import java.io.File

@Parcelize
data class AddRecognitionRequest(
    @SerializedName("comment")
    val comment: String? = "",
    @SerializedName("files")
    val files: List<File>? = null,
    @SerializedName("points")
    val points: Int? = null,
    @SerializedName("recepiantUsers")
    val recepiantUsers: List<String>? = null,
    @SerializedName("recognitionTypeId")
    val recognitionTypeId: String? = null,
    @SerializedName("senderId")
    val senderId: String? = null,
    @SerializedName("visible")
    val visible: Boolean? = false
) : Parcelable