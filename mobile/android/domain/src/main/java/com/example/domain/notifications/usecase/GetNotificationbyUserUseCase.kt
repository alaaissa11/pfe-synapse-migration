package com.example.domain.notifications.usecase

import com.example.domain.common.BaseResult
import com.example.domain.notifications.model.dto.GetListNotificationsReponse
import com.example.domain.notifications.repository.NotificationsRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetNotificationbyUserUseCase @Inject constructor(private val notifRepository: NotificationsRepository) {
    suspend fun invoke(url: String, idUser: String)
            : Flow<BaseResult<GetListNotificationsReponse, String>> {
        return notifRepository.getNotificationsByRepository(url, idUser)
    }
}