package com.example.data.notifications.module

import com.example.data.common.remote.NetworkModule
import com.example.data.notifications.remote.NotificationsApi
import com.example.data.notifications.repository.NotificationRepositoryImpl
import com.example.domain.notifications.repository.NotificationsRepository
import com.example.domain.notifications.usecase.GetNotificationbyUserUseCase
import com.example.domain.notifications.usecase.NotificationUseCases
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class NotificationsModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): NotificationsApi {
        return retrofit.create(NotificationsApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(notifpi: NotificationsApi): NotificationsRepository {
        return NotificationRepositoryImpl(notifpi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: NotificationsRepository) = NotificationUseCases(
        getNotificationbyUser = GetNotificationbyUserUseCase(repository),
    )
}