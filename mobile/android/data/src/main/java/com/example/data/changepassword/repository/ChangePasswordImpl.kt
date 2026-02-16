package com.example.data.changepassword.repository

import com.example.data.changepassword.remote.ChangePasswordApi
import com.example.domain.common.BaseResult
import com.example.domain.user.changepassword.dto.ChangePasswordRequest
import com.example.domain.user.changepassword.repository.ChangePasswordRepository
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
class ChangePasswordImpl @Inject constructor(
    private val changepasswordApi: ChangePasswordApi,
) : ChangePasswordRepository {
    override suspend fun changepassword(changepasswordRequest: ChangePasswordRequest): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = changepasswordApi.changepassword(changepasswordRequest)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    Timber.tag("auth").e(err)
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

}