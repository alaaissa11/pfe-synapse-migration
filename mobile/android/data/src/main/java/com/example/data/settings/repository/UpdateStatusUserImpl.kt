package com.example.data.settings.repository

import android.annotation.SuppressLint
import com.example.data.settings.remote.UpdateStatusUserApi
import com.example.domain.common.BaseResult
import com.example.domain.settings.dto.UpdateStatusUserRequest
import com.example.domain.settings.repository.UpdateStatusUserRepository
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
class UpdateStatusUserImpl @Inject constructor(
    private val updateStatusUserApi: UpdateStatusUserApi,
) : UpdateStatusUserRepository{

    @SuppressLint("TimberTagLength")
    override suspend fun updateStatus(
        url: String,
        updateStatusUserRequest: UpdateStatusUserRequest
    ): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("UpdateStatusUserImpl|updateStatus").d("response")
                val response = updateStatusUserApi.updateStatusUser(url, updateStatusUserRequest)
                if (response.isSuccessful) {
                    Timber.tag("UpdateStatusUserImpl|updateStatus").d("Successful")
                    response.body()?.let{ body ->
                        emit(BaseResult.Success(body))
                    }?:run{
                        Timber.tag("UpdateStatusUserImpl|updateStatus").w("response body is null")
                    }

                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()?.charStream(), type
                    )?:"unknown"
                    Timber.tag("UpdateStatusUserImpl|updateStatus").e(err)
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("UpdateStatusUserImpl|updateStatus").e(exception)

                emit(BaseResult.ErrorUnknown())
            }
        }
    }

}