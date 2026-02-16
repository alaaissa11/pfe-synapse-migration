package com.example.data.giftshop.module

import com.example.data.common.remote.NetworkModule
import com.example.data.giftshop.api.GiftShopApi
import com.example.data.giftshop.repository.GiftShopRepositoryImpl
import com.example.domain.giftshop.repository.GiftShopRepository
import com.example.domain.giftshop.usecase.DemandGiftUseCase
import com.example.domain.giftshop.usecase.GetHistoryGiftUseCase
import com.example.domain.giftshop.usecase.GetListGiftUseCase
import com.example.domain.giftshop.usecase.GiftShopUseCases
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import retrofit2.Retrofit
import javax.inject.Singleton

@Module(includes = [NetworkModule::class])
@InstallIn(SingletonComponent::class)
class GiftShopModule {

    @Singleton
    @Provides
    fun provideAuthApi(retrofit: Retrofit): GiftShopApi {
        return retrofit.create(GiftShopApi::class.java)
    }

    @Singleton
    @Provides
    fun provideProductRepository(giftshopApi: GiftShopApi): GiftShopRepository {
        return GiftShopRepositoryImpl(giftshopApi)
    }

    @Singleton
    @Provides
    fun provideUseCases(repository: GiftShopRepository) = GiftShopUseCases(
        getListGiftUseCase = GetListGiftUseCase(repository),
        demandGiftUseCase = DemandGiftUseCase(repository),
        getHistoryGiftUseCase = GetHistoryGiftUseCase(repository)

    )

}