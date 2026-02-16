package com.example.data.points.module

import com.example.data.common.remote.NetworkModule
import com.example.data.points.remote.PointsApi
import com.example.data.points.repository.PointsImpl
import com.example.domain.points.repsitory.PointsRepository
import com.example.domain.points.usecase.GetHistoryPointsUseCase
import com.example.domain.points.usecase.GetPointsbyUserUseCase
import com.example.domain.points.usecase.PointsUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class PointsModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): PointsApi {
        return retrofit.create(PointsApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(pointsApi: PointsApi): PointsRepository {
        return PointsImpl(pointsApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: PointsRepository) =
        PointsUseCase(
            getPointsbyUserUseCase = GetPointsbyUserUseCase(repository),
            getHistoryPointsUseCase = GetHistoryPointsUseCase(repository)
        )
}