package com.example.data.tasks.remote

import com.example.domain.tasks.model.dto.UpdateTaskRequest
import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.PUT
import retrofit2.http.Url

interface TasksApi {
    @PUT
    suspend fun updateTaskStatus(
        @Url url: String,
        @Body updateTaskRequest: UpdateTaskRequest
    ): Response<Boolean>
}