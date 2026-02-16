package com.example.synapse.ui.presentation.application

import android.app.Application
import com.example.domain.objectives.model.Objective
import com.example.domain.user.authentification.dto.Company
import com.example.data.authentification.local.LocalUser
import dagger.hilt.android.HiltAndroidApp
import kotlinx.coroutines.flow.MutableStateFlow
import timber.log.Timber

@HiltAndroidApp
class SynapseApplication : Application() {
    private val mInstance: SynapseApplication? = null

    override fun onCreate() {
        super.onCreate()
        //FirebaseApp.initializeApp(this)
        Timber.plant(Timber.DebugTree())


    }

    companion object {
        var user: LocalUser? = null
        var userCompany: List<Company>? = null
        var sumPoints = 0
        var pointsToGive = 0
        var clickedonEmployeeObjectives = MutableStateFlow(Objective(id = ""))
        var idObjectif: String = ""
        var skipSplashScreen = false

        fun resetData() {
            user = null
            userCompany = null
            sumPoints = 0
            pointsToGive = 0
            clickedonEmployeeObjectives = MutableStateFlow(Objective(id = ""))
            idObjectif = ""
            skipSplashScreen = false
        }

    }


    fun getInstance(): SynapseApplication? {
        return mInstance
    }
}