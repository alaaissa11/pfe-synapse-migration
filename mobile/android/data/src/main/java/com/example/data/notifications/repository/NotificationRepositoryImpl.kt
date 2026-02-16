package com.example.data.notifications.repository

import com.example.data.notifications.remote.NotificationsApi
import com.example.domain.common.BaseResult
import com.example.domain.notifications.model.dto.GetListNotificationsReponse
import com.example.domain.notifications.repository.NotificationsRepository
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
class NotificationRepositoryImpl @Inject constructor(private val notificationsApi: NotificationsApi) :
    NotificationsRepository {
    override fun getNotificationsByRepository(url: String, idUser: String): Flow<BaseResult<GetListNotificationsReponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = notificationsApi.getNotificationebyUser(url, idUser)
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