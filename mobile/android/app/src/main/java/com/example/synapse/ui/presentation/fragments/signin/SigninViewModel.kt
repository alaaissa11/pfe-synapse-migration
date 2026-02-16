package com.example.synapse.ui.presentation.fragments.signin

import android.content.Context
import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.toLocalUser
import com.example.data.authentification.local.todomainUser
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Company
import com.example.domain.user.authentification.dto.SignInRequest
import com.example.domain.user.authentification.dto.SigninResponse
import com.example.domain.user.authentification.usecase.AuthentificationUseCases
import com.example.domain.user.authentification.usecase.GetLocalUserUseCase
import com.example.domain.user.authentification.usecase.SaveUserInLocalUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.EMAIL_REGEX
import com.example.synapse.ui.presentation.utils.MIN_PASSWORD
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import timber.log.Timber
import javax.inject.Inject

@HiltViewModel
class SigninViewModel @Inject constructor(
    private val authentificationUseCases: AuthentificationUseCases,
    private val saveUserInLocalUseCase: SaveUserInLocalUseCase,
    private val getuserLocalUseCase: GetLocalUserUseCase
) :
    ViewModel(),
    LifecycleObserver {
    private val _emailoutel = MutableStateFlow("")
    private val _motdepasse = MutableStateFlow("")
    var _signin =
        MutableStateFlow<BaseResult<SigninResponse,
                String>>(BaseResult.Init)
    val signin: StateFlow<BaseResult<SigninResponse,
            String>>
        get() = _signin

    val isSubmitEnabled: Flow<Boolean> =
        combine(_emailoutel, _motdepasse) { emailoutel, motdepasse ->

            val regexEmail = EMAIL_REGEX
            val isPasswordCorrect = motdepasse.length > MIN_PASSWORD

            val mailandpassword = emailoutel.matches(regexEmail.toRegex()) && isPasswordCorrect

            return@combine mailandpassword
        }

    private val _localuser =
        MutableStateFlow(LocalUser())
    val localuser: StateFlow<LocalUser> get() = _localuser

    fun getuserFromLocal() {
        viewModelScope.launch {
            val user = getuserLocalUseCase.invoke()  // User
            _localuser.value = user.toLocalUser()
        }
    }


    fun setEmail(name: String) {
        _emailoutel.value = name.trim()
    }

    fun setPassword(password: String) {
        _motdepasse.value = password.trim()
    }

    fun saveUserInLocal(context: Context, user: Company, onSuccess : () -> Unit){
        viewModelScope.launch {
            withContext(Dispatchers.IO){
                val localUser = LocalUser(
                    responsibilityLevel = user.user?.function?.responsabilityLevel,
                    description = user.user?.function?.description,
                    profilePicture = user.user?.profilePicture,
                    phoneNumber = user.user?.phoneNumber,
                    email = user.user?.email,
                    bio = user.user?.bio,
                    prenom = user.user?.prenom,
                    userId = user.user?.userId?:"",
                    nom = user.user?.nom,
                    urlBackend = user.urlBackend + "api/"
                )
                PreferencesManager.getInstance(context).userID = user.user?.userId
                SynapseApplication.user = localUser

                saveUserInLocalUseCase.invoke(localUser.todomainUser())

                withContext(Dispatchers.Main){
                    onSuccess.invoke()
                }
            }
        }
    }

    fun signIn(signInRequest: SignInRequest) {
        viewModelScope.launch {
            authentificationUseCases.signInUseCase.invoke(signInRequest)
                .onStart {
                    _signin.value = BaseResult.Loading
                }
                .catch { e ->
                    // Log l'erreur et émet un état d'erreur
                    Timber.e(e, "Erreur lors de la connexion")
                    _signin.value = BaseResult.ErrorUnknown()
                }
                .collect { result ->
                    when (result) {
                        is BaseResult.Success -> _signin.value = result
                        is BaseResult.ErrorWrongEntry -> _signin.value = result
                        is BaseResult.ErrorUnknown -> _signin.value = result
                        // pas besoin d'un else ici si tu as couvert tous les cas
                    }
                }
        }
    }


}