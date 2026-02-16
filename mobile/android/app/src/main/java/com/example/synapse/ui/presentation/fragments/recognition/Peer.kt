package com.example.synapse.ui.presentation.fragments.recognition

import android.os.Parcelable
import com.example.domain.user.authentification.model.Function
import kotlinx.parcelize.Parcelize

@Parcelize
data class Peer(
    var IsSelected: Boolean = false,
    val image: Int? = null,
    val email: String? = null,
    val function: Function? = null,
    val nom: String? = null,
    val phoneNumber: String? = null,
    val prenom: String? = null,
    val role: String? = null,
    val userId: String? = null,
    val profilePicture: String?
) : Parcelable