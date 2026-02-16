package com.example.domain.user.authentification.usecase


import com.example.domain.user.authentification.model.User
import com.example.domain.user.authentification.repository.AuthRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class SaveUserInLocalUseCase @Inject constructor(private val authRepository: AuthRepository) {
    suspend fun invoke(user: User)
            : Boolean {
        return authRepository.saveUserInLocal(user)
    }
}