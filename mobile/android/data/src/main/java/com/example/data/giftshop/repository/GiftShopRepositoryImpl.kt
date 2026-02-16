package com.example.data.giftshop.repository

import com.example.data.giftshop.api.GiftShopApi
import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.Gift
import com.example.domain.giftshop.dto.GiftShopResponse
import com.example.domain.giftshop.repository.GiftShopRepository
import com.example.domain.recognition.model.Recognition
import com.example.domain.user.authentification.dto.SigninResponse
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import timber.log.Timber
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
@ExperimentalCoroutinesApi
class GiftShopRepositoryImpl @Inject constructor(private val giftshopApi: GiftShopApi) :
    GiftShopRepository {

    override suspend fun getListGift(url: String): Flow<BaseResult<ArrayList<GiftShopResponse>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = giftshopApi.getListGift(url)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<SigninResponse>() {}.type
                    val err = Gson().fromJson<SigninResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun demandGift(
        url: String,
        userId: String,
        giftId: String,
        quantity: String
    ): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = giftshopApi.demandeGift(url, userId, giftId, quantity)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<SigninResponse>() {}.type
                    val err = Gson().fromJson<SigninResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun getHistoryGifts(url: String, userId: String): Flow<BaseResult<ArrayList<Gift>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = giftshopApi.getHistoryGifts(url, userId)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    var list = ArrayList<Gift>()
                    body.forEach {
                        list.add(
                           Gift(
                               dateValidation =it.dateValidation,
                               quantity = it.quantity,
                               gift = it.gift,
                               idHistorique = it.idHistorique,
                               nbrePoints = it.nbrePoints
                           )
                        )
                    }
                    emit(BaseResult.Success(list.toCollection(ArrayList())))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    Timber.tag("error").e(err)
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("exception").e(exception)

                emit(BaseResult.ErrorUnknown())
            }
        }
    }
}