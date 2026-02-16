package com.example.domain.recognition.model.dto


import com.google.gson.annotations.SerializedName

data class AddCommentOrLikeRecognitionRequest(
    @SerializedName("isLike")
    val isLike: Boolean?=null,
    @SerializedName("comment")
    val comment: String?=null,
    @SerializedName("recognition")
    val recognition: String?=null,
    @SerializedName("sender")
    val sender: String?=null
)