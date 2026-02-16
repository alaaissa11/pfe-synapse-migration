package com.example.domain.user.authentification.usecase

import com.example.domain.user.authentification.repository.AuthRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class SaveTokenUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(token: String)
            : Boolean {
        return authRepository.saveToken(token)
    }
}