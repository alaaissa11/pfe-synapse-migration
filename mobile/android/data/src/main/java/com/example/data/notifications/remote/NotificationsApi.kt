package com.example.data.notifications.remote

import com.example.domain.notifications.model.dto.GetListNotificationsReponse
import retrofit2.Response
import retrofit2.http.GET
import retrofit2.http.Query
import retrofit2.http.Url

interface NotificationsApi {
    @GET
    suspend fun getNotificationebyUser(
        @Url url: String,
        @Query("Id") id: String
    ): Response<GetListNotificationsReponse>
}