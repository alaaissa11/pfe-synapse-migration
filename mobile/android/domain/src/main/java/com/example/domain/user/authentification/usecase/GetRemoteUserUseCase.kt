package com.example.domain.user.authentification.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.model.User
import com.example.domain.user.authentification.repository.AuthRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetRemoteUserUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(userId: String)
            : Flow<BaseResult<User, String>> {
        return authRepository.getUserRemoteById(userId)
    }
}
