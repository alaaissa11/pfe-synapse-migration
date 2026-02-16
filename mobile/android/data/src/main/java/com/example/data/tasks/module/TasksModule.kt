package com.example.data.tasks.module

import com.example.data.common.remote.NetworkModule
import com.example.data.tasks.remote.TasksApi
import com.example.data.tasks.repository.TasksImpl
import com.example.domain.tasks.repository.TasksRepository
import com.example.domain.tasks.usecase.UpdateStatutTaskUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class TasksModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): TasksApi {
        return retrofit.create(TasksApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(tasksApi: TasksApi): TasksRepository {
        return TasksImpl(tasksApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: TasksRepository) =
        UpdateStatutTaskUseCase(repository)
}