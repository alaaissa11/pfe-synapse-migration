package com.example.synapse.ui.presentation.fragments.signin

import android.content.Context
import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.core.widget.addTextChangedListener
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.data.authentification.local.LocalUser
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Company
import com.example.domain.user.authentification.dto.SignInRequest
import com.example.domain.user.authentification.dto.UserModel
import com.example.domain.user.authentification.model.User
import com.example.synapse.R
import com.example.synapse.databinding.FragmentSigninBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment

import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class SigninFragment :
    BaseFragment<FragmentSigninBinding>(FragmentSigninBinding::inflate) {
    private val viewModel: SigninViewModel by activityViewModels()


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        viewModel.getuserFromLocal()
        initListeners()
        collectFlow()
        initDialogLoading()
        binding.boutonSingnIn.setOnClickListener {
           signIn()
        }
        binding.forgotPassword.setOnClickListener {
            view.findNavController().navigate(R.id.action_signinFragment_to_forgotPasswordFragment)
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                activity?.finish()
            }
        })
    }

    private fun initListeners() {
        binding.editTextmail.addTextChangedListener {
            viewModel.setEmail(it.toString())
        }
        binding.editTextpassword.addTextChangedListener {
            viewModel.setPassword(it.toString())
        }
    }

    private fun signIn(){

        val email = binding.editTextmail.text.toString()
        val password = binding.editTextpassword.text.toString()

        viewModel.signIn(
            SignInRequest(
                email,
                password
            )
        )
    }

    private fun collectFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.isSubmitEnabled.collect {
                    binding.boutonSingnIn.isEnabled = it
                }
            }
        }
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.signin.collect {
                    when (it) {
                        is BaseResult.Success -> {

                            Timber.tag("userdata").e(it.data.toString())
                            viewModel._signin.value = BaseResult.NoContent
                            //SynapseApplication.user = it.data.userModel?.user
                            if (it.data.firstLogin == true){
                                dialogLoading.dismiss()
                                val action = SigninFragmentDirections.actionSigninFragmentToNewPasswordFragment(
                                    binding.editTextpassword.text.toString(),
                                    binding.editTextmail.text.toString(),
                                    true
                                )
                                findNavController().navigate(action)
                            }else{
                                storeUser(it.data.user)
                                val companies = it.data.listCompany
                                if (companies !=null && companies.size > 1){
                                    dialogLoading.dismiss()
                                    SynapseApplication.userCompany = it.data.listCompany
                                    view?.findNavController()?.navigate(R.id.fragmentChooseTenant2)
                                }else{
                                    dialogLoading.dismiss()
                                    showSnackbar(R.string.no_company_found) // Affiche "Entreprise non trouvée" (assure-toi que cette ressource string existe)
                                    findNavController().navigate(R.id.action_global_homeHostFragment)
                                }
                            }


                        }
                        is BaseResult.Loading -> {
                            dialogLoading.show()
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("signIn").e(it.toString())
                            showSnackbar(R.string.check_entries)
                            dialogLoading.dismiss()
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("signIn").e("ErrorUnknown")
                            showSnackbar(R.string.check_entries)
                            dialogLoading.dismiss()
                        }
                    }
                }
            }
        }


    }


    private fun collectUserFromlocal(user: Company){
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.localuser.collect {
                    Timber.tag("user_local").e(it.toString())
                    Timber.tag("remote_local").e(user.toString())
                    if (!it.userId.isNullOrEmpty()){
                        if (it.userId != user.user?.userId){
                            unsubscribeUserFromTopic(it.userId!!, user)
                            Timber.tag("user_local").e("local is not identical to remote")
                        }else{
                            Timber.tag("user_local").e("local identical to remote")
                            saveUserInLocal(user)
                        }
                    }else{
                        subscribeUserToTopic(user.user?.userId!!, user)
                        Timber.tag("user_local").e("null!!!!")
                    }

                }
            }
        }

    }


    private fun setLoggedInStatus(status: Boolean) {
        PreferencesManager.getInstance(requireContext()).isUserConnected = status
    }
    private fun storeUser(user:User?) {
        if (user == null) return

        val localUser = LocalUser(
            responsibilityLevel = user.function?.responsabilityLevel,
            description = user.function?.description,
            profilePicture = user.profilePicture,
            phoneNumber = user.phoneNumber,
            email = user.email,
            bio = user.bio,
            prenom = user.prenom,
            userId = user.userId ?: "",
            nom = user.nom,
            urlBackend = "http://192.168.1.20:42900/"
        )

        SynapseApplication.user = localUser
        PreferencesManager.getInstance(requireContext()).userID = localUser.userId
        PreferencesManager.getInstance(requireContext()).isUserConnected = true
    }


    private fun saveUserInLocal(user: Company) {
        viewModel.saveUserInLocal(requireContext(), user){
            Timber.tag("user_local").i("User successfully saved")
            setLoggedInStatus(true)
            dialogLoading.dismiss()
            view?.findNavController()
                ?.navigate(R.id.action_global_homeHostFragment)
        }
    }

    private fun subscribeUserToTopic(userId: String, user: Company){

            val msg = "Simulation: Subscribed to topic $userId"
            saveUserInLocal(user)

            // Log de debug
            Timber.tag("local_messaging").e(msg)

            // Notification à l'utilisateur (facultatif)
            Toast.makeText(requireContext(), msg, Toast.LENGTH_SHORT).show()

    }

    private fun unsubscribeUserFromTopic(userId: String, user: Company){

        val msg = "Simulation: Unsubscribed from topic $userId"

        subscribeUserToTopic(user.user?.userId!!, user)
        Timber.tag("local_messaging").e(msg)
        Toast.makeText(requireContext(), msg, Toast.LENGTH_SHORT).show()
        }

}
