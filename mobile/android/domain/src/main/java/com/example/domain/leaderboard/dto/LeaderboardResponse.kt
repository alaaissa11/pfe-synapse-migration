package com.example.domain.leaderboard.dto

import android.os.Parcelable
import kotlinx.parcelize.Parcelize

@Parcelize
class LeaderboardResponse : ArrayList<LeaderboardResponseItem>(), Parcelable