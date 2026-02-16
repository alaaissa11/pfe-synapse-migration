package com.example.domain.user.authentification.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.SignInRequest
import com.example.domain.user.authentification.dto.SigninResponse
import com.example.domain.user.authentification.repository.AuthRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class SigninUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(signInRequest: SignInRequest)
            : Flow<BaseResult<SigninResponse, String>> {
        return authRepository.signin(signInRequest)
    }
}