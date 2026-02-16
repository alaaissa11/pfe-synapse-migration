package com.example.synapse.ui.presentation.fragments.settings

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.data.common.preferences.PreferencesManager
import com.example.synapse.R
import com.example.synapse.databinding.FragmentSettingsBinding
import com.example.synapse.ui.presentation.activities.main.MainActivity
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.utils.TO_HOME
import dagger.hilt.android.AndroidEntryPoint

@AndroidEntryPoint
class SettingsFragment :
    BaseFragment<FragmentSettingsBinding>(FragmentSettingsBinding::inflate) {
    private val viewModel: SettingsViewModel by activityViewModels()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                activity?.finish()
            }
        })

        binding.cardGift.setOnClickListener {
            findNavController().navigate(R.id.giftShopFragment)
        }
        binding.cardLogout.setOnClickListener {
            PreferencesManager.getInstance(requireContext()).clear()
            SynapseApplication.resetData()
            PreferencesManager.getInstance(requireContext()).isFirstRun = false
            startActivity(MainActivity())
        }
        binding.cardSettings.setOnClickListener {
            val action = SettingsFragmentDirections.actionSettingsFragmentToFragmentNotifSettings()
            findNavController().navigate(action)
        }
        binding.cardPersonalDevelopement.setOnClickListener {

            dialogLoading.show()

            viewModel.refreshLocalUser(requireContext(), {
                dialogLoading.dismiss()
                goToGoalsFragment(view)
            },{
                dialogLoading.dismiss()
                goToGoalsFragment(view)
            })

        }
    }

    private fun goToGoalsFragment(view : View){
        SynapseApplication.user.let{
            if (it?.responsibilityLevel == "2") {
                val action =
                    SettingsFragmentDirections.actionSettingsFragmentToListGoalsCollabFragment2()
                findNavController().navigate(action)
            } else {
                val action =
                    SettingsFragmentDirections.actionSettingsFragmentToListofGoalsForManager()
                view.findNavController()
                    .navigate(action)
            }
        }

    }

    private fun startActivity(activity: Activity) {
        val intent = Intent(requireActivity(), activity::class.java)
        intent.flags = Intent.FLAG_ACTIVITY_CLEAR_TOP or Intent.FLAG_ACTIVITY_NEW_TASK
        intent.action = TO_HOME
        requireActivity().startActivity(intent)
        requireActivity().finish()
    }

}
