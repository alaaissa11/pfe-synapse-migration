package com.example.domain.user.authentification.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.GetPeersResponse
import com.example.domain.user.authentification.repository.AuthRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetPeersUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(url: String, Id:String)
            : Flow<BaseResult<GetPeersResponse, String>> {
        return authRepository.getPeers(url, Id)
    }
}