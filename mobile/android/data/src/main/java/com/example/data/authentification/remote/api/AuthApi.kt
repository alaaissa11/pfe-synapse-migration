package com.example.data.authentification.remote.api

import com.example.domain.user.authentification.dto.*
import retrofit2.Response
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory
import retrofit2.http.*

interface AuthApi {

    @POST
    suspend fun signin(
        @Url url: String,
        @Body signInRequest: SignInRequest
    ): Response<SigninResponse>

    @GET
    suspend fun getAllPeers(
        @Url url: String,
        @Query("Id") id: String
    ): Response<GetPeersResponse>

    @POST("Auth/AddFcmToken")
    suspend fun addFCMToken(
        @Body addFCMTokenRequest: AddFCMTokenRequest
    ): Response<Boolean>

    @GET
    suspend fun getBadges(
        @Url url: String,
        @Query("id") id: String
    ): Response<GetBadgesResponse>

    @GET
    suspend fun getUserById(
        @Url url: String,
        @Query("UserId") id: String
    ): Response<GetUserResponse>
}

object RetrofitClient {

    private val retrofit = Retrofit.Builder()
        .baseUrl("http://192.168.1.20:42900/api/") // ✅ localhost for Android emulator
        .addConverterFactory(GsonConverterFactory.create())
        .build()

    val authApi: AuthApi = retrofit.create(AuthApi::class.java)
}
