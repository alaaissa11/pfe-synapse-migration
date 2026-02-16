package com.example.data.updateprofil.module

import com.example.data.common.remote.NetworkModule
import com.example.data.updateprofil.remote.UpdateProfilApi
import com.example.data.updateprofil.repository.UpdateProfilImpl
import com.example.domain.user.updateprofil.repository.UpdateProfilRepository
import com.example.domain.user.updateprofil.usecase.UpdateProfilUseCase
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class UpdateProfilModule {
    @Singleton
    @Provides
    fun provideChangePasswordApi(retrofit: Retrofit): UpdateProfilApi {
        return retrofit.create(UpdateProfilApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(updateprofil: UpdateProfilApi): UpdateProfilRepository {
        return UpdateProfilImpl(updateprofil)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: UpdateProfilRepository) = UpdateProfilUseCase(
        updateProfilRepository = repository
    )
}