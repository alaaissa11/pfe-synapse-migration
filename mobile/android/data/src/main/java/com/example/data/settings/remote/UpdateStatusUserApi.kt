package com.example.data.settings.remote

import com.example.domain.settings.dto.UpdateStatusUserRequest
import retrofit2.Response
import retrofit2.http.*

interface UpdateStatusUserApi {

    @PUT
    suspend fun updateStatusUser(
        @Url url: String,
        @Body updateStatusUserRequest : UpdateStatusUserRequest
    ): Response<Boolean>
}