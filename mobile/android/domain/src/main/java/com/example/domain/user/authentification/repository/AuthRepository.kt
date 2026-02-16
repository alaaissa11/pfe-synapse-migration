package com.example.domain.user.authentification.repository

import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.*
import com.example.domain.user.authentification.model.User





import kotlinx.coroutines.flow.Flow

interface AuthRepository {
    // Remote operations
    suspend fun signin(signInRequest: SignInRequest): Flow<BaseResult<SigninResponse, String>>

    suspend fun getPeers(url: String, id: String): Flow<BaseResult<GetPeersResponse, String>>

    suspend fun addFCMToken(addFCMTokenRequest: AddFCMTokenRequest): Flow<BaseResult<Boolean, String>>

    suspend fun getBadges(url: String, id: String): Flow<BaseResult<ArrayList<Badge>, String>>

    suspend fun getUserRemoteById(userId: String): Flow<BaseResult<User, String>>

    // Local operations (Room database)
    suspend fun saveUserInLocal(user: User): Boolean


    suspend fun getUser(): List<User>

    suspend fun saveIsLoggedIn(isLoggedIn: Boolean): Boolean

    suspend fun getStatusLogin(): Flow<Boolean>

    suspend fun saveUserId(userId: String): Boolean

    suspend fun getUserId(): Flow<String>

    suspend fun saveToken(token: String): Boolean

    suspend fun getToken(): Flow<String>
}
