package com.example.domain.leaderboard.dto

import android.os.Parcelable
import kotlinx.parcelize.Parcelize

@Parcelize
data class LeaderboardResponseItem(
    val numberPoint: Int?,
    val user: User?
) : Parcelable