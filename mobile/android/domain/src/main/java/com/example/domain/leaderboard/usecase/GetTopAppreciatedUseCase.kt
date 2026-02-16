package com.example.domain.leaderboard.usecase

import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import com.example.domain.leaderboard.repository.LeaderboardRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject

class GetTopAppreciatedUseCase @Inject constructor(private val leaderboardRepository: LeaderboardRepository) {
    suspend operator fun invoke(url: String, month: Int, year: Int): Flow<BaseResult<LeaderboardResponse, String>> {
        return leaderboardRepository.getTopAppreciated(url, month, year)
    }
}