package com.example.domain.user.authentification.usecase

import com.example.domain.user.authentification.repository.AuthRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class SaveuserIdUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(userId: String)
            : Boolean {
        return authRepository.saveUserId(userId)
    }
}