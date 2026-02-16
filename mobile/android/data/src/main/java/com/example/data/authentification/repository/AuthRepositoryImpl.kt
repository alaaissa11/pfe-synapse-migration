package com.example.data.authentification.repository




import android.util.Log
import com.example.data.authentification.local.LocalDatabase
import com.example.data.authentification.local.UserRoomDao
import com.example.data.authentification.remote.api.AuthApi
import com.example.data.authentification.remote.api.RetrofitClient
import com.example.data.common.local.UserData
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.*
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.toLocalUser
import com.example.data.authentification.local.todomainUser
import com.example.domain.user.authentification.model.User

import com.example.domain.user.authentification.repository.AuthRepository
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
class AuthRepositoryImpl @Inject constructor(
    private val authApi: AuthApi,
    private val userdata: UserData,
    private val localDataBase: LocalDatabase,
    private val userDao: UserRoomDao,

) : AuthRepository {



    override suspend fun signin(signInRequest: SignInRequest): Flow<BaseResult<SigninResponse, String>> {
        return flow {
            try {
                val response = authApi.signin("Auth/Login", signInRequest)


                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<SigninResponse>() {}.type
                    val err = Gson().fromJson<SigninResponse>(
                        response.errorBody()?.charStream(), type
                    )
                    emit(BaseResult.ErrorWrongEntry(err.toString()))
                }
            } catch (exception: Exception) {
                // 🔍 Log de l'exception
                Log.e("SigninError", "Exception during signin", exception)
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun getPeers(url: String, Id: String): Flow<BaseResult<GetPeersResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = authApi.getAllPeers(url, Id)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<GetPeersResponse>() {}.type
                    val err = Gson().fromJson<GetPeersResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun saveIsLoggedIn(isLoggedIn: Boolean): Boolean = try {
        userdata.saveIsloggedIn(isLoggedIn)
        true
    } catch (ex: Exception) {
        false
    }


    override suspend fun getStatusLogin(): Flow<Boolean> {
        return userdata.isloggedIn
    }


    override suspend fun saveUserId(userId: String): Boolean = try {
        userdata.saveUserID(userId)
        true
    } catch (ex: Exception) {
        false
    }

    override suspend fun getUserId(): Flow<String> {
        return userdata.userid
    }

    override suspend fun saveToken(token: String): Boolean = try {
        userdata.saveToken(token)
        true
    } catch (ex: Exception) {
        false
    }

    override suspend fun getToken(): Flow<String> {
        return userdata.token
    }

    override suspend fun addFCMToken(addFCMTokenRequest: AddFCMTokenRequest): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = authApi.addFCMToken(addFCMTokenRequest)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<GetPeersResponse>() {}.type
                    val err = Gson().fromJson<GetPeersResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun getBadges(url: String, id: String): Flow<BaseResult<ArrayList<Badge>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = authApi.getBadges(url, id)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    var list = ArrayList<Badge>()
                    body.forEach {
                        Timber.tag("recognition").e(it.toString())
                        list.add(
                            Badge(
                                icon = it.icon
                            )
                        )
                    }
                    emit(BaseResult.Success(list.toCollection(ArrayList())))
                } else {
                    val type = object : TypeToken<GetPeersResponse>() {}.type
                    val err = Gson().fromJson<GetPeersResponse>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override suspend fun saveUserInLocal(user: User): Boolean {
        return try {
            userDao.upsert(user.toLocalUser()) > 0
        } catch (e: Exception) {
            false
        }
    }


    override suspend fun getUser(): List<User> {
        return userDao.getAll().map { it.todomainUser() }
    }


    override suspend fun getUserRemoteById(userId: String): Flow<BaseResult<User, String>> {
        return flow {
            try {
                val response = authApi.getUserById("User/GetUserUserById", userId)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    val localUser = localDataBase.userRoomDao().getUserById(userId) ?: LocalUser(userId)
                    // Met à jour localUser avec les données du body
                    localUser.apply {
                        responsibilityLevel = body.function?.responsabilityLevel
                        description = body.function?.description
                        profilePicture = body.photoProfile
                        phoneNumber = body.phoneNumber
                        email = body.email
                        bio = body.bio
                        prenom = body.prenom
                        nom = body.nom
                    }
                    localDataBase.userRoomDao().update(localUser)

                    // Converti LocalUser en User (modèle domaine)
                    val user = localUser.todomainUser() // à implémenter

                    emit(BaseResult.Success(user))
                } else {
                    val localUser = localDataBase.userRoomDao().getUserById(userId)
                    if (localUser != null) {
                        emit(BaseResult.Success(localUser.todomainUser()))
                    } else {
                        val type = object : TypeToken<SigninResponse>() {}.type
                        val err = Gson().fromJson<SigninResponse>(
                            response.errorBody()?.charStream(), type
                        )
                        emit(BaseResult.ErrorWrongEntry(err.toString()))
                    }
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }
    }



    // Other methods...
}



