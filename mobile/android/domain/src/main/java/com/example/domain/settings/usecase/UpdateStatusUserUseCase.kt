package com.example.domain.settings.usecase

import com.example.domain.common.BaseResult
import com.example.domain.settings.dto.UpdateStatusUserRequest
import com.example.domain.settings.repository.UpdateStatusUserRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class UpdateStatusUserUseCase @Inject constructor(private val updateStatusUserRepository: UpdateStatusUserRepository) {
    suspend fun invoke(url: String, updateStatusUserRequest: UpdateStatusUserRequest)
            : Flow<BaseResult<Boolean, String>> {
        return updateStatusUserRepository.updateStatus(url, updateStatusUserRequest)
    }
}