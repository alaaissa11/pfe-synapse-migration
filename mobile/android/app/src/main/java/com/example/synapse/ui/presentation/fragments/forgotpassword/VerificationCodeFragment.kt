package com.example.synapse.ui.presentation.fragments.forgotpassword

import android.os.Bundle
import android.view.View
import androidx.navigation.fragment.findNavController
import com.example.synapse.R
import com.example.synapse.databinding.FragmentVerificationCodeBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import timber.log.Timber


@AndroidEntryPoint
class VerificationCodeFragment :
    BaseFragment<FragmentVerificationCodeBinding>(FragmentVerificationCodeBinding::inflate) {
    var code: String = ""
    var mail: String = ""

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        getArgument()
        setViews()
    }

    private fun getArgument() {
        arguments.let {
            code = VerificationCodeFragmentArgs.fromBundle(it!!).verificationCode
            mail = VerificationCodeFragmentArgs.fromBundle(it).mail

        }
    }

    private fun setViews() {
        binding.boutonNext.setOnClickListener {
            if (binding.verificationcode.text.toString() == code) {
                Timber.tag("").e("")
                val action =
                    VerificationCodeFragmentDirections.actionVerificationCodeFragmentToNewPasswordFragment(
                        code,
                        mail,
                        false
                    )
                findNavController().navigate(action)
            } else {
                showSnackbar(R.string.verify_code)
            }
        }

    }

}
