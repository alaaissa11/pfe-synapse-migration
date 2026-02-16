package com.example.domain.recognition.model


import android.os.Parcelable
import com.example.domain.recognition.model.dto.*
import com.example.domain.recognition.model.dto.RecognitionType
import com.example.domain.recognition.model.dto.Sender
import com.example.domain.user.authentification.model.User
import com.google.gson.annotations.SerializedName
import kotlinx.parcelize.Parcelize

@Parcelize
data class Recognition(
    @SerializedName("code")
    val code: String?=null,
    @SerializedName("comments")
    val comments: List<Comment>?=null,
    @SerializedName("dateCreation")
    val dateCreation: String?=null,
    @SerializedName("id")
    val id: String?=null,
    @SerializedName("message")
    val message: String?=null,
    @SerializedName("pointNumber")
    val pointNumber: Int?=null,
    @SerializedName("recepiants")
    val recepiants: List<Recepiant>?=null,
    @SerializedName("recognitionType")
    val recognitionType: RecognitionType?=null,
    @SerializedName("sender")
    val sender: Sender?=null,
    @SerializedName("urlFiles")
    val urlFiles: List<String>?=null,
    @SerializedName("userLikes")
    val userLikes: List<String>?=null,
    @SerializedName("userLikesInfo")
    val userLikesInfo: List<UserLike>?=null,
    var isLiked: Boolean? = null,
    var nbrLikes: Int = 0 ,

    ) : Parcelable