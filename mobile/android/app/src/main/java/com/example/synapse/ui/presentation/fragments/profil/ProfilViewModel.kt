package com.example.synapse.ui.presentation.fragments.profil

import androidx.lifecycle.LifecycleObserver
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Badge
import com.example.domain.user.authentification.usecase.GetBadgesUseCase
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.utils.Endpoints.GetBadges
import dagger.hilt.android.lifecycle.HiltViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.onStart
import kotlinx.coroutines.launch
import javax.inject.Inject

@HiltViewModel
class ProfilViewModel @Inject constructor(
    private val getBadgesUseCase: GetBadgesUseCase
) :
    ViewModel(),
    LifecycleObserver {
     var _badges =
        MutableStateFlow<BaseResult<ArrayList<Badge>,
                String>>(BaseResult.Init)
    val badges: StateFlow<BaseResult<ArrayList<Badge>,
            String>>
        get() = _badges

    fun getBadges(id: String) {
        viewModelScope.launch {
            getBadgesUseCase.invoke("http://192.168.1.20:42900/api/" + GetBadges,
                id)
                .onStart {
                    _badges.value = BaseResult.Loading
                }
                .collect {
                    when (it) {
                        is BaseResult.Success -> {
                            _badges.value = it
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            _badges.value = it
                        }
                        is BaseResult.ErrorUnknown -> {
                            _badges.value = it
                        }
                        else -> {}
                    }
                }
        }
    }

}
