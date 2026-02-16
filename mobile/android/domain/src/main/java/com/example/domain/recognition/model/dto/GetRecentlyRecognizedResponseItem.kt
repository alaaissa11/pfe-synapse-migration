package com.example.domain.recognition.model.dto

data class GetRecentlyRecognizedResponseItem(
    val date: String,
    val nom: String,
    val photoProfile: String,
    val prenom: String,
    val userId: String
)