package com.example.data.settings.module

import com.example.data.common.remote.NetworkModule
import com.example.data.settings.remote.UpdateStatusUserApi
import com.example.data.settings.repository.UpdateStatusUserImpl
import com.example.domain.settings.repository.UpdateStatusUserRepository
import com.example.domain.settings.usecase.UpdateStatusUserUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class UpdateStatusUserModule {
    @Singleton
    @Provides
    fun provideApi(retrofit: Retrofit): UpdateStatusUserApi {
        return retrofit.create(UpdateStatusUserApi::class.java)
    }

    @Singleton
    @Provides
    fun provideRepository(api: UpdateStatusUserApi): UpdateStatusUserRepository {
        return UpdateStatusUserImpl(api)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: UpdateStatusUserRepository) =
        UpdateStatusUserUseCase(repository)
}