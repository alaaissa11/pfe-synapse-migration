package com.example.domain.user.authentification.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Badge
import com.example.domain.user.authentification.dto.GetBadgesResponse
import com.example.domain.user.authentification.repository.AuthRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetBadgesUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(url: String, id:String)
            : Flow<BaseResult<ArrayList<Badge>, String>> {
        return authRepository.getBadges(url, id)
    }
}