package com.example.domain.user.changepassword.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.changepassword.dto.ChangePasswordRequest
import com.example.domain.user.changepassword.repository.ChangePasswordRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class ChangePasswordUseCase @Inject constructor(private val changepasswordRepository: ChangePasswordRepository) {
    suspend fun invoke(changePasswordRequest: ChangePasswordRequest)
            : Flow<BaseResult<Boolean, String>> {
        return changepasswordRepository.changepassword(changePasswordRequest)
    }
}