package com.example.data.authentification.local

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.PrimaryKey

@Entity(tableName = "localuser")
data class LocalUser(
    @PrimaryKey
    @ColumnInfo(name = "userId")
    var userId: String= "",  // clé primaire non null

    @ColumnInfo(name = "bio") var bio: String? = null,
    @ColumnInfo(name = "email") var email: String? = null,
    @ColumnInfo(name = "description") var description: String? = null,
    @ColumnInfo(name = "responsibilityLevel") var responsibilityLevel: String? = null,
    @ColumnInfo(name = "nom") var nom: String? = null,
    @ColumnInfo(name = "phoneNumber") var phoneNumber: String? = null,
    @ColumnInfo(name = "prenom") var prenom: String? = null,
    @ColumnInfo(name = "profilePicture") var profilePicture: String? = null,
    @ColumnInfo(name = "role") var role: String? = null,
    @ColumnInfo(name = "urlBackend") var urlBackend: String? = null
)
