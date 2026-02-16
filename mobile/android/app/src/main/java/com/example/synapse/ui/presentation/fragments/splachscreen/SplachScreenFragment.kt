package com.example.synapse.ui.presentation.fragments.splachscreen

import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.View
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.synapse.databinding.FragmentSplachScreenBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import kotlinx.coroutines.launch
import timber.log.Timber

class SplachScreenFragment :
    BaseFragment<FragmentSplachScreenBinding>(FragmentSplachScreenBinding::inflate) {
    private val viewModel: SplachScreenViewModel by activityViewModels()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        if (SynapseApplication.skipSplashScreen){
            setRedirection()
        }else{
            Handler(Looper.getMainLooper()).postDelayed({
                setRedirection ()
            }, 6000)
        }
    }

    private fun getLoggedInStatus() =
        PreferencesManager.getInstance(requireContext()).isUserConnected

    private fun setRedirection (){
        val userId = PreferencesManager.getInstance(requireContext()).userID?:""
        val isLoggedIn = getLoggedInStatus() && userId.isNotEmpty()

        Timber.tag("setRedirection").d("userId = $userId")
        Timber.tag("setRedirection").i("isLoggedIn = $isLoggedIn")

        if (!isLoggedIn) {

            if(PreferencesManager.getInstance(requireContext()).isFirstRun){
                navigateToWizard()
            }else{
                navigatetoSignIn()
            }
        } else {
            viewModel.getUserFromRemote(userId)
            collectUserFromRemote()
        }

    }
    private fun navigatetoSignIn(){
        val action = SplachScreenFragmentDirections.actionSplachScreenFragmentToSigninForgetPasswordnavigation()
        view?.findNavController()
            ?.navigate(action)
    }
    private fun navigateToHome(){
        val action =  SplachScreenFragmentDirections.actionSplachScreenFragmentToHomeHostFragment()
        view?.findNavController()
            ?.navigate(action)
    }

    private fun navigateToWizard(){
        val action =  SplachScreenFragmentDirections.actionSplachScreenFragmentToWizardFirstFragment()
        view?.findNavController()
            ?.navigate(action)
    }

    private fun collectUserFromRemote(){
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.RESUMED) {
                viewModel.remoteUser.collect {
                    when (it) {
                        is BaseResult.Success -> {

                            Timber.tag("collectUserFromRemote").d(it.data.toString())
                            SynapseApplication.user = it.data
                            PreferencesManager.getInstance(requireContext()).userID = it.data.userId
                            navigateToHome()
                        }
                        is BaseResult.Loading -> {
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("collectUserFromRemote").e(it.toString())
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("collectUserFromRemote").e("ErrorUnknown")
                        }
                    }

                }
            }
        }

    }

}
