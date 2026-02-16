package com.example.data.skills.module

import com.example.data.common.remote.NetworkModule
import com.example.data.skills.remote.SkillsApi
import com.example.data.skills.repository.SkillsRepositoryImpl
import com.example.domain.skills.repsoitory.SkillsRepository
import com.example.domain.skills.usecases.GetAllSkillsUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class SkillsModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): SkillsApi {
        return retrofit.create(SkillsApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(skillsApi: SkillsApi): SkillsRepository {
        return SkillsRepositoryImpl(skillsApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: SkillsRepository) =
        GetAllSkillsUseCase(repository)
}