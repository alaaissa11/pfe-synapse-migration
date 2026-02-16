package com.example.data.objectives.module

import com.example.data.common.remote.NetworkModule
import com.example.data.objectives.remote.ObjectivesApi
import com.example.data.objectives.repository.ObjectiveImpl
import com.example.domain.objectives.repository.ObjectivesRepository
import com.example.domain.objectives.usecase.GetObjectivesUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class ObjectivesModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): ObjectivesApi {
        return retrofit.create(ObjectivesApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(objectivesApi: ObjectivesApi): ObjectivesRepository {
        return ObjectiveImpl(objectivesApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: ObjectivesRepository) =
        GetObjectivesUseCase(repository)
}