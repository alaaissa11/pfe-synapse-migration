package com.example.data.changepassword.module

import com.example.data.changepassword.remote.ChangePasswordApi
import com.example.data.changepassword.repository.ChangePasswordImpl
import com.example.data.common.remote.NetworkModule
import com.example.domain.user.changepassword.repository.ChangePasswordRepository
import com.example.domain.user.changepassword.usecase.ChangePasswordUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class ChangePasswordModule {
    @Singleton
    @Provides
    fun provideChangePasswordApi(retrofit: Retrofit): ChangePasswordApi {
        return retrofit.create(ChangePasswordApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(changepasswordApi: ChangePasswordApi): ChangePasswordRepository {
        return ChangePasswordImpl(changepasswordApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: ChangePasswordRepository) = ChangePasswordUseCase(
        changepasswordRepository = repository
    )
}