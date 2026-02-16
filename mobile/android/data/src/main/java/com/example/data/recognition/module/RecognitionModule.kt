package com.example.data.recognition.module

import com.example.data.common.remote.NetworkModule
import com.example.data.recognition.remote.RecognitionApi
import com.example.data.recognition.repository.RecognitionImpl
import com.example.domain.recognition.repository.RecognitionRepository
import com.example.domain.recognition.usecase.AddRecognitionUseCase
import com.example.domain.recognition.usecase.GetRecognitonTypeUseCase
import com.example.domain.recognition.usecase.RecognitionUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class RecognitionModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): RecognitionApi {
        return retrofit.create(RecognitionApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(recognitionApi: RecognitionApi): RecognitionRepository {
        return RecognitionImpl(recognitionApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: RecognitionRepository) =
        RecognitionUseCase(
            addRecognitionUseCase = AddRecognitionUseCase(repository),
            getRecognitionUseCase = GetRecognitonTypeUseCase(repository)
        )
}