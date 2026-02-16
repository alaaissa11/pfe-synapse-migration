package com.example.domain.recognition.model.dto

data class GetAllUsersResponseItem(
    val bio: String,
    val email: String,
    val function: Function,
    val nom: String,
    val phoneNumber: String,
    val photoProfile: String,
    val prenom: String,
    val userId: String
)