package com.example.domain.user.authentification.usecase

data class AuthentificationUseCases(
    val signInUseCase: SigninUseCase,
    val getPeersUseCase: GetPeersUseCase,
    val saveuserIdUseCase: SaveuserIdUseCase,
    val getUserIdUseCase: GetUserIdUseCase
)