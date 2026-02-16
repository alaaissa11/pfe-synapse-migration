package com.example.data.leaderboard.module

import com.example.data.common.remote.NetworkModule
import com.example.data.leaderboard.remote.api.LeaderboardApi
import com.example.data.leaderboard.repository.LeaderboardRepositoryImpl
import com.example.domain.leaderboard.repository.LeaderboardRepository
import com.example.domain.leaderboard.usecase.GetTopAppreciatedUseCase
import com.example.domain.leaderboard.usecase.GetTopGenerousUseCase
import com.example.domain.leaderboard.usecase.LeaderboardUseCases
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class LeaderboardModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): LeaderboardApi {
        return retrofit.create(LeaderboardApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(leaderboardApi: LeaderboardApi): LeaderboardRepository {
        return LeaderboardRepositoryImpl(leaderboardApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: LeaderboardRepository) = LeaderboardUseCases(
        getTopAppreciatedUseCase = GetTopAppreciatedUseCase(repository),
        getTopGenerousUseCase = GetTopGenerousUseCase(repository)
    )
}