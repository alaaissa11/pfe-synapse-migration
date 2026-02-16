package com.example.domain.settings.repository

import com.example.domain.common.BaseResult
import com.example.domain.settings.dto.UpdateStatusUserRequest
import kotlinx.coroutines.flow.Flow

interface UpdateStatusUserRepository {
    suspend fun updateStatus(url: String, updateStatusUserRequest: UpdateStatusUserRequest)
            : Flow<BaseResult<Boolean, String>>
}