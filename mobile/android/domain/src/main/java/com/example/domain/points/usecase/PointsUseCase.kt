package com.example.domain.points.usecase

data class PointsUseCase(
    val getPointsbyUserUseCase: GetPointsbyUserUseCase,
    val getHistoryPointsUseCase: GetHistoryPointsUseCase
)