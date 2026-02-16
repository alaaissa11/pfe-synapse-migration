package com.example.domain.user.authentification.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.AddFCMTokenRequest
import com.example.domain.user.authentification.repository.AuthRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject

class AddFCMTokenUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(addFCMTokenRequest: AddFCMTokenRequest)
            : Flow<BaseResult<Boolean, String>> {
        return authRepository.addFCMToken(addFCMTokenRequest)
    }
}