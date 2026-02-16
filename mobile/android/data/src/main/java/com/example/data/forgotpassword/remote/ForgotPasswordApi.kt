package com.example.data.forgotpassword.remote

import com.example.domain.user.forgotpassword.dto.ForgotPasswordRequest
import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.POST
import retrofit2.http.Url

interface ForgotPasswordApi {
    @POST("Auth/ForgetPassword")
    suspend fun forgotpassword(
        @Body forgotpasswordRequest: ForgotPasswordRequest
    ): Response<String>
}