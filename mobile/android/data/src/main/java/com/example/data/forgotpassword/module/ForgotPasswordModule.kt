package com.example.data.forgotpassword.module

import com.example.data.common.remote.NetworkModule
import com.example.data.forgotpassword.remote.ForgotPasswordApi
import com.example.data.forgotpassword.repository.ForgotPasswordImpl
import com.example.domain.user.forgotpassword.repository.ForgotPasswordRepository
import com.example.domain.user.forgotpassword.usecase.ForgotPasswordUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class ForgotPasswordModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): ForgotPasswordApi {
        return retrofit.create(ForgotPasswordApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(forgotpasswordApi: ForgotPasswordApi): ForgotPasswordRepository {
        return ForgotPasswordImpl(forgotpasswordApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: ForgotPasswordRepository) = ForgotPasswordUseCase(
        forgotPasswordRepository = repository
    )
}