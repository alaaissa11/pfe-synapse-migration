package com.example.domain.leaderboard.repository

import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import kotlinx.coroutines.flow.Flow

interface LeaderboardRepository {

    suspend fun getTopAppreciated(url: String, month: Int, year: Int)
            : Flow<BaseResult<LeaderboardResponse, String>>

    suspend fun getTopGenerous(url: String, month: Int, year: Int)
            : Flow<BaseResult<LeaderboardResponse, String>>
}