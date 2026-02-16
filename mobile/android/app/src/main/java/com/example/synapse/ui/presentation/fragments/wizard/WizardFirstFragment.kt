package com.example.synapse.ui.presentation.fragments.wizard

import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.core.text.HtmlCompat
import androidx.core.text.HtmlCompat.FROM_HTML_MODE_LEGACY
import androidx.navigation.findNavController
import com.example.data.common.preferences.PreferencesManager
import com.example.synapse.R
import com.example.synapse.databinding.FragmentWizardFirstBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment

class WizardFirstFragment : BaseFragment<FragmentWizardFirstBinding>(FragmentWizardFirstBinding::inflate){

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        PreferencesManager.getInstance(requireContext()).isFirstRun = false

        val title = HtmlCompat.fromHtml(requireContext().getString(R.string.wizard_first_title), FROM_HTML_MODE_LEGACY)
        val description = HtmlCompat.fromHtml(requireContext().getString(R.string.wizard_first_description), FROM_HTML_MODE_LEGACY)
        binding.wizardFirstTitle.text = title
        binding.wizardFirstDescription.text = description

        binding.wizardFirstBtnNext.setOnClickListener {
            val action =  WizardFirstFragmentDirections.actionWizardFirstFragmentToWizardSecondFragment()
            view.findNavController().navigate(action)
        }

        binding.wizardFirstBtnSkip.setOnClickListener {
            val action =  WizardFirstFragmentDirections.actionWizardFirstFragmentToSigninForgetPasswordnavigation()
            view.findNavController().navigate(action)

        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                activity?.finish()
            }
        })
    }
}
