package com.example.domain.points.repsitory

import com.example.domain.common.BaseResult
import com.example.domain.points.History
import com.example.domain.points.dto.GetPointsHistoryResponse
import com.example.domain.points.dto.GetPointsbyUserResponse
import com.example.domain.points.dto.ResetPointsRequest
import kotlinx.coroutines.flow.Flow

interface PointsRepository {
    fun getPointsbyUser(url: String, userId: String)
            : Flow<BaseResult<GetPointsbyUserResponse, String>>
    fun gethistoryPointsbyUser(url: String, userId: String)
            : Flow<BaseResult<ArrayList<History>, String>>
    fun resetPoints(url: String, resetPointsRequest:ResetPointsRequest)
            : Flow<BaseResult<Boolean, String>>
}