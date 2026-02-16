package com.example.data.points.remote

import com.example.domain.points.dto.GetPointsHistoryResponse
import com.example.domain.points.dto.GetPointsbyUserResponse
import com.example.domain.points.dto.ResetPointsRequest
import retrofit2.Response
import retrofit2.http.*

interface PointsApi {
    @GET
    suspend fun getPointsByUser(
        @Url url: String,
        @Query("userId") userId: String,
    ): Response<GetPointsbyUserResponse>

    @GET
    suspend fun getHistoryPointsByUser(
        @Url url: String,
        @Query("userId") userId: String,
    ): Response<GetPointsHistoryResponse>

    @POST
    suspend fun reseatGivebalePoint(
        @Url url: String,
        @Body resetPointsRequest: ResetPointsRequest,
    ): Response<Boolean>
}