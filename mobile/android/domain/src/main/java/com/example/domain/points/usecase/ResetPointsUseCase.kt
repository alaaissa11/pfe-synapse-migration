package com.example.domain.points.usecase

import com.example.domain.common.BaseResult
import com.example.domain.points.History
import com.example.domain.points.dto.ResetPointsRequest
import com.example.domain.points.repsitory.PointsRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class ResetPointsUseCase @Inject constructor(private val pointsRepository: PointsRepository) {
    fun invoke(url: String, resetPointsRequest: ResetPointsRequest)
            : Flow<BaseResult<Boolean, String>> {
        return pointsRepository.resetPoints(url, resetPointsRequest)
    }
}