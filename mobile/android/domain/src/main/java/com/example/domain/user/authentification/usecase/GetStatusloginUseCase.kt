package com.example.domain.user.authentification.usecase

import com.example.domain.user.authentification.repository.AuthRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetStatusloginUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun execute()
            : Flow<Boolean> {
        return authRepository.getStatusLogin()
    }
}