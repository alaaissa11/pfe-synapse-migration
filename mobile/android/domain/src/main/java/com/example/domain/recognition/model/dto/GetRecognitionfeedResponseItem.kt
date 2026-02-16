package com.example.domain.recognition.model.dto


import com.google.gson.annotations.SerializedName

data class GetRecognitionfeedResponseItem(
    @SerializedName("code")
    val code: String?,
    @SerializedName("comments")
    val comments: List<Comment>?,
    @SerializedName("dateCreation")
    val dateCreation: String?,
    @SerializedName("id")
    val id: String?,
    @SerializedName("message")
    val message: String?,
    @SerializedName("pointNumber")
    val pointNumber: Int?,
    @SerializedName("recepiants")
    val recepiants: List<Recepiant>?,
    @SerializedName("recognitionType")
    val recognitionType: RecognitionType?,
    @SerializedName("sender")
    val sender: Sender?,
    @SerializedName("urlFiles")
    val urlFiles: List<String>?,
    @SerializedName("userLikes")
    val userLikes: List<String>?,
    @SerializedName("userLikesInfo")
    val userLikesInfo: List<UserLike>?=null,
)