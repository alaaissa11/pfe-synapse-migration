package com.example.domain.user.authentification.dto

import com.example.domain.user.authentification.model.User
import com.google.gson.annotations.SerializedName

/*
"userId": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
"nom": "string",
"prenom": "string",
"email": "string",
"phoneNumber": "string",
"bio": "string",
"function": {
    "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
    "description": "string",
    "responsabilityLevel": 0,
    "department": {
        "id": "3fa85f64-5717-4562-b3fc-2c963f66afa6",
        "code": "string",
        "libelle": "string"
    }
},
"photoProfile": "string"
 */
data class GetUserResponse(
    @SerializedName("userId")
    val userId: String?,
    @SerializedName("nom")
    val nom: String?,
    @SerializedName("prenom")
    val prenom: String?,
    @SerializedName("email")
    val email: String?,
    @SerializedName("phoneNumber")
    val phoneNumber: String?,
    @SerializedName("bio")
    val bio: String,
    @SerializedName("function")
    val function: Function?,
    @SerializedName("photoProfile")
    val photoProfile: String,
)

data class Function(
    @SerializedName("userId")
    val userId: String?,
    @SerializedName("description")
    val description: String?,
    @SerializedName("responsabilityLevel")
    val responsabilityLevel: String?,
)

