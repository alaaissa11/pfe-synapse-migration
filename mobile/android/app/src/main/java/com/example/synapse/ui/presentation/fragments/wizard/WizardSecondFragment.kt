package com.example.synapse.ui.presentation.fragments.wizard

import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.core.text.HtmlCompat
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.synapse.R
import com.example.synapse.databinding.FragmentWizardSecondBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment

class WizardSecondFragment : BaseFragment<FragmentWizardSecondBinding>(FragmentWizardSecondBinding::inflate){

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        val title = HtmlCompat.fromHtml(requireContext().getString(R.string.wizard_second_title),
            HtmlCompat.FROM_HTML_MODE_LEGACY
        )
        val description = HtmlCompat.fromHtml(requireContext().getString(R.string.wizard_second_description),
            HtmlCompat.FROM_HTML_MODE_LEGACY
        )
        binding.wizardSecondTitle.text = title
        binding.wizardSecondDescription.text = description

        binding.wizardSecondBtnNext.setOnClickListener {
            val action = WizardSecondFragmentDirections.actionWizardSecondFragmentToWizardThirdFragment()
            view.findNavController().navigate(action)
        }

        binding.wizardSecondBtnSkip.setOnClickListener {
            val action = WizardSecondFragmentDirections.actionWizardSecondFragmentToSigninForgetPasswordnavigation()
            view.findNavController().navigate(action)

        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
    }
}
