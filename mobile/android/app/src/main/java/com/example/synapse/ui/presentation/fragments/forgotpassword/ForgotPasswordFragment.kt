package com.example.synapse.ui.presentation.fragments.forgotpassword

import android.app.AlertDialog
import android.app.Dialog
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.Window
import android.widget.Button
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.domain.user.forgotpassword.dto.ForgotPasswordRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentForgotPasswordBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.utils.EMAIL_REGEX
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber

@AndroidEntryPoint
class ForgotPasswordFragment :
    BaseFragment<FragmentForgotPasswordBinding>(FragmentForgotPasswordBinding::inflate) {
    lateinit var requestSendDialog: Dialog
    private val viewModel: ForgetPasswordViewModel by activityViewModels()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        Timber.tag("ForgotPasswordFragment").e("ForgotPasswordFragment")

        setViews()
        initDialogConfirmAddRecognition()

        collectForgotPassword()

    }

    private fun setViews() {

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        binding.boutonSend.setOnClickListener {

            val emailValue = binding.forgotPasswordTextfield.text.toString()
            val regexEmail = EMAIL_REGEX
            val isValidMail = emailValue.matches(regexEmail.toRegex())
            if(emailValue.isEmpty() || emailValue.isBlank()){
                //The field Email address is missing
                showSnackbar(R.string.missing_mail_address)
            }else if(!isValidMail){
                //The Email address is invalid
                showSnackbar(R.string.invalid_mail_address)
            }else {
                initDialogLoading()
                viewModel.forgotPassword(ForgotPasswordRequest(emailValue))
            }
        }
    }

    private fun initDialogConfirmAddRecognition() {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_request_sent, null)
        dialogBuilder.setView(dialogView)
        requestSendDialog = dialogBuilder.create()
        requestSendDialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
        requestSendDialog.window!!.setBackgroundDrawableResource(R.drawable.background_dialog)
        requestSendDialog.setCancelable(true)
        val confirmButton = dialogView.findViewById<Button>(R.id.bouton_singn_in)
        confirmButton.setOnClickListener {
            requestSendDialog.dismiss()
            view?.findNavController()
                ?.navigate(R.id.action_forgotPasswordFragment_to_signinFragment)
        }
    }

    private fun collectForgotPassword() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.forgotpwd.collect {
                    when (it) {

                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            Timber.tag("Success").e(it.data)
                            val code = it.data
                            val action =
                                ForgotPasswordFragmentDirections.actionForgotPasswordFragmentToVerificationCodeFragment(
                                    code,
                                    binding.forgotPasswordTextfield.text.toString()
                                )
                            view?.findNavController()?.navigate(action)
                        }
                        is BaseResult.Loading -> {
                            Timber.tag("Loading").e("Loading")

                            dialogLoading.show()
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("ErrorUnknown").e("ErrorUnknown")

                            showSnackbar(R.string.verify_email_address)
                            dialogLoading.dismiss()
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("ErrorWrongEntry").e("ErrorWrongEntry")

                            showSnackbar(R.string.verify_email_address)
                            dialogLoading.dismiss()
                        }
                        BaseResult.Init -> {
                            Timber.tag("Init").e("Init")

                            Timber.tag("init").e("init")
                        }
                        BaseResult.NoContent -> {
                            Timber.tag("NoContent").e("NoContent")

                            showSnackbar(R.string.verify_email_address)
                            dialogLoading.dismiss()

                        }
                    }
                }
            }
        }


    }

}
