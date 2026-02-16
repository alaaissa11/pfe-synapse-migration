package com.example.domain.user.forgotpassword.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.forgotpassword.dto.ForgotPasswordRequest
import com.example.domain.user.forgotpassword.repository.ForgotPasswordRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class ForgotPasswordUseCase @Inject constructor(private val forgotPasswordRepository: ForgotPasswordRepository) {
    suspend fun invoke(forgotPasswordRequest: ForgotPasswordRequest)
            : Flow<BaseResult<String, String>> {
        return forgotPasswordRepository.forgotpassword(forgotPasswordRequest)
    }
}