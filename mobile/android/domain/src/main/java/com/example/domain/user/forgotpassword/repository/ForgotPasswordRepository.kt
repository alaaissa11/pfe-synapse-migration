package com.example.domain.user.forgotpassword.repository

import com.example.domain.common.BaseResult
import com.example.domain.user.forgotpassword.dto.ForgotPasswordRequest
import kotlinx.coroutines.flow.Flow

interface ForgotPasswordRepository {
    suspend fun forgotpassword(forgotpasswordRequest: ForgotPasswordRequest)
            : Flow<BaseResult<String, String>>
}