package com.example.data.authentification.module

import android.app.Application
import android.content.Context
import androidx.room.Room
import com.example.data.authentification.local.LocalDatabase
import com.example.data.authentification.local.UserRoomDao
import com.example.data.authentification.remote.api.AuthApi
import com.example.data.authentification.repository.AuthRepositoryImpl
import com.example.data.common.local.UserData
import com.example.data.common.remote.NetworkModule
import com.example.data.authentification.local.LocalUser
import com.example.domain.user.authentification.repository.AuthRepository
import com.example.domain.user.authentification.usecase.*
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.android.qualifiers.ApplicationContext
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class AuthModule {
    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): AuthApi {
        return retrofit.create(AuthApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(authApi: AuthApi, userData: UserData,localdatabase:LocalDatabase,userDao: UserRoomDao): AuthRepository {
        return AuthRepositoryImpl(authApi, userData, localdatabase,userDao)
    }


    @Singleton
    @Provides
    fun provideUseCases(repository: AuthRepository) = AuthentificationUseCases(
        signInUseCase = SigninUseCase(repository),
        getPeersUseCase = GetPeersUseCase(repository),
        saveuserIdUseCase = SaveuserIdUseCase(repository),
        getUserIdUseCase = GetUserIdUseCase(repository)
    )
}