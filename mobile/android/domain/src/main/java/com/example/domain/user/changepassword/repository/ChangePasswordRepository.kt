package com.example.domain.user.changepassword.repository

import com.example.domain.common.BaseResult
import com.example.domain.user.changepassword.dto.ChangePasswordRequest
import kotlinx.coroutines.flow.Flow

interface ChangePasswordRepository {
    suspend fun changepassword(changepasswordRequest: ChangePasswordRequest)
            : Flow<BaseResult<Boolean, String>>
}