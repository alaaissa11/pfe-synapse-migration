package com.example.domain.user.authentification.usecase


import com.example.domain.user.authentification.model.User
import com.example.domain.user.authentification.repository.AuthRepository
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetLocalUserUseCase @Inject constructor(private val authRepository: AuthRepository) {

    suspend operator fun invoke(): User {
        val users = authRepository.getUser()
        return if (users.isNotEmpty()) {
            users.last()
        } else {
            // User par défaut avec des valeurs null ou par défaut
            User(
                userId = "default_user_id",
                bio = null,
                email = null,
                function = null,
                nom = null,
                phoneNumber = null,
                prenom = null,
                profilePicture = null,
                role = null
            )
        }
    }
}
