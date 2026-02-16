package com.example.data.leaderboard.remote.api

import com.example.domain.leaderboard.dto.LeaderboardResponse
import retrofit2.Response
import retrofit2.http.GET
import retrofit2.http.Query
import retrofit2.http.Url

interface LeaderboardApi {

    @GET
    suspend fun getTopAppreciated(
        @Url url: String,
        @Query("Month") month: Int?,
        @Query("Year") year: Int?
    ): Response<LeaderboardResponse>

    @GET
    suspend fun getTopGenerous(
        @Url url: String,
        @Query("Month") month: Int?,
        @Query("Year") year: Int?
    ): Response<LeaderboardResponse>
}