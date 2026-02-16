package com.example.domain.leaderboard.dto

import android.os.Parcelable
import kotlinx.parcelize.Parcelize

@Parcelize
data class User(
    val nom: String,
    val photoProfile: String,
    val prenom: String,
    val userId: String
) : Parcelable