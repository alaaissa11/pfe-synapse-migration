package com.example.data.forgotpassword.repository

import com.example.data.BuildConfig
import com.example.data.forgotpassword.remote.ForgotPasswordApi
import com.example.domain.common.BaseResult
import com.example.domain.user.forgotpassword.dto.ForgotPasswordRequest
import com.example.domain.user.forgotpassword.repository.ForgotPasswordRepository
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
class ForgotPasswordImpl @Inject constructor(
    private val forgotpasswordApi: ForgotPasswordApi,
) : ForgotPasswordRepository {
    override suspend fun forgotpassword(forgotPasswordRequest: ForgotPasswordRequest): Flow<BaseResult<String, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = forgotpasswordApi.forgotpassword(
                    forgotPasswordRequest
                )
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
