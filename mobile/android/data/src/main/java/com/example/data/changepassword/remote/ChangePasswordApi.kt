package com.example.data.changepassword.remote

import com.example.domain.user.changepassword.dto.ChangePasswordRequest
import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.POST
import retrofit2.http.Url

interface ChangePasswordApi {
    @POST("Auth/ResetPassword")
    suspend fun changepassword(
        @Body changePasswordRequest: ChangePasswordRequest
    ): Response<Boolean>
}