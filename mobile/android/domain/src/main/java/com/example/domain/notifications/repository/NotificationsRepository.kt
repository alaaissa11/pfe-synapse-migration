package com.example.domain.notifications.repository

import com.example.domain.common.BaseResult
import com.example.domain.notifications.model.dto.GetListNotificationsReponse
import kotlinx.coroutines.flow.Flow

interface NotificationsRepository {
    fun getNotificationsByRepository(url: String, idUser: String)
            : Flow<BaseResult<GetListNotificationsReponse, String>>
}