package com.example.domain.user.authentification.usecase

import com.example.domain.user.authentification.repository.AuthRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class SaveisLoggedInUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(isloggedin: Boolean)
            : Boolean {
        return authRepository.saveIsLoggedIn(isloggedin)
    }
}