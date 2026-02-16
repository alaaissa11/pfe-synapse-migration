package com.example.data.points.repository

import com.example.data.points.remote.PointsApi
import com.example.domain.common.BaseResult
import com.example.domain.points.History
import com.example.domain.points.dto.GetPointsHistoryResponse
import com.example.domain.points.dto.GetPointsbyUserResponse
import com.example.domain.points.dto.ResetPointsRequest
import com.example.domain.points.repsitory.PointsRepository
import com.example.domain.recognition.model.Recognition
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
class PointsImpl @Inject constructor(
    private val pointsApi: PointsApi,
) : PointsRepository {
    override fun getPointsbyUser(url: String, userId: String): Flow<BaseResult<GetPointsbyUserResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = pointsApi.getPointsByUser(url, userId)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override fun gethistoryPointsbyUser(url: String, userId: String): Flow<BaseResult<ArrayList<History>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = pointsApi.getHistoryPointsByUser(url, userId)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    var list = ArrayList<History>()
                    body.forEach {
                        list.add(
                            History(
                                pointsNumber = it.pointsNumber,
                                collaborateur = it.collaborateur,
                                 createdDate = it.createdDate,
                                isReceveid = it.isReceveid
                            )
                        )
                    }
                    emit(BaseResult.Success(list.toCollection(ArrayList())))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override fun resetPoints(url: String, resetPointsRequest: ResetPointsRequest): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = pointsApi.reseatGivebalePoint(url, resetPointsRequest)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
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