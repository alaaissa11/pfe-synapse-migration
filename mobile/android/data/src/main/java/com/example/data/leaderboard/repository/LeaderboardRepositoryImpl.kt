package com.example.data.leaderboard.repository

import com.example.data.leaderboard.remote.api.LeaderboardApi
import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import com.example.domain.leaderboard.repository.LeaderboardRepository
import com.example.domain.user.authentification.dto.SigninResponse
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import timber.log.Timber
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
@ExperimentalCoroutinesApi
class LeaderboardRepositoryImpl @Inject constructor(private val leaderboardApi: LeaderboardApi) :
    LeaderboardRepository {
    override suspend fun getTopAppreciated(url: String, month: Int, year: Int): Flow<BaseResult<LeaderboardResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = leaderboardApi.getTopAppreciated(url, month, year)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<SigninResponse>() {}.type
                    val err = Gson().fromJson<SigninResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun getTopGenerous(url: String, month: Int, year: Int): Flow<BaseResult<LeaderboardResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = leaderboardApi.getTopGenerous(url, month, year)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<SigninResponse>() {}.type
                    val err = Gson().fromJson<SigninResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }
}