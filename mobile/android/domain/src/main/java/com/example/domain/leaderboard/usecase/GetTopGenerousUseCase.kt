package com.example.domain.leaderboard.usecase

import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import com.example.domain.leaderboard.repository.LeaderboardRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetTopGenerousUseCase @Inject constructor(private val leaderboardRepository: LeaderboardRepository) {
    suspend operator fun invoke(url: String, month: Int, year: Int): Flow<BaseResult<LeaderboardResponse, String>> {
        return leaderboardRepository.getTopGenerous(url, month, year)
    }
}