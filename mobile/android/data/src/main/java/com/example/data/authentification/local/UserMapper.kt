package com.example.data.authentification.local

import com.example.domain.user.authentification.model.Function
import com.example.domain.user.authentification.model.User

// Conversion de User (domain) vers LocalUser (data)
fun User.toLocalUser(): LocalUser = LocalUser(
    userId = userId ?: "", // Garantit un userId non-null
    bio = bio,
    email = email,
    description = function?.description,
    responsibilityLevel = function?.responsabilityLevel,
    nom = nom,
    phoneNumber = phoneNumber,
    prenom = prenom,
    profilePicture = profilePicture,
    role = role,
    //urlBackend = urlBackend // Corrigé la typo (urlBackend vs urlBackend)
)

fun LocalUser.todomainUser(): User = User(
    userId = userId, // Déjà non-null dans LocalUser
    bio = bio,
    email = email,
    function = toDomainFunction(),
    nom = nom,
    phoneNumber = phoneNumber,
    prenom = prenom,
    profilePicture = profilePicture,
    role = role,
    //urlBackend  = urlBackend
)


private fun LocalUser.toDomainFunction(): Function? =
    if (description != null || responsibilityLevel != null) {
        Function(
            description = description,
            responsabilityLevel = responsibilityLevel
        )
    } else {
        null
    }