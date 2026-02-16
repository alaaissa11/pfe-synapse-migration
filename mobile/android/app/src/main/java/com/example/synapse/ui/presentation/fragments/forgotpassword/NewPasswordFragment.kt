package com.example.synapse.ui.presentation.fragments.forgotpassword

import android.os.Bundle
import android.view.View
import androidx.core.widget.addTextChangedListener
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.domain.user.changepassword.dto.ChangePasswordRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentNewPasswordBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber

@AndroidEntryPoint
class NewPasswordFragment :
    BaseFragment<FragmentNewPasswordBinding>(FragmentNewPasswordBinding::inflate) {
    private val viewModel: NewPasswordViewModel by activityViewModels()
    var code: String? = ""
    var mail: String = ""
    var defaultPassword: Boolean = false
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        initListeners()
        collectNextEnabled()
        collectChangePassword()
        getArgument()
        setViews()
    }

    private fun initListeners() {
        binding.passwordone.addTextChangedListener {
            viewModel.setpasswordone(it.toString())
        }
        binding.passwordtwo.addTextChangedListener {
            viewModel.setpasswordtwo(it.toString())
        }
    }

    private fun collectNextEnabled() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.isSubmitEnabled.collect {
                    binding.boutonNext.isEnabled = it
                }
            }
        }
    }

    private fun collectChangePassword() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.changepassword.collect {
                    when (it) {

                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            Timber.tag("Success").e(it.data.toString())
                            val response = it.data
                            if (response) {
                                showSnackbar(R.string.password_changed_succefuly)
                                findNavController().navigate(R.id.signinFragment)
                            } else {
                                showSnackbar(R.string.check_internet_or_entries)
                            }

                        }
                        is BaseResult.Loading -> {
                            Timber.tag("Loading").e("Loading")

                            dialogLoading.show()
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("ErrorUnknown").e("ErrorUnknown")

                            showSnackbar(R.string.check_internet_or_entries)
                            dialogLoading.dismiss()
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("ErrorWrongEntry").e("ErrorWrongEntry")

                            showSnackbar(R.string.check_internet_or_entries)
                            dialogLoading.dismiss()
                        }
                        BaseResult.Init -> {
                            Timber.tag("init").e("init")
                        }
                        BaseResult.NoContent -> {
                            Timber.tag("NoContent").e("NoContent")

                            showSnackbar(R.string.check_entries)
                            dialogLoading.dismiss()

                        }
                    }
                }
            }
        }

    }

    private fun getArgument() {
        arguments?.let {
            code = NewPasswordFragmentArgs.fromBundle(it).verificationCode
            mail = NewPasswordFragmentArgs.fromBundle(it).mail
            defaultPassword = NewPasswordFragmentArgs.fromBundle(it).defaultPassword
        }
    }

    private fun setViews() {
        binding.boutonNext.setOnClickListener {
            initDialogLoading()
            viewModel.changePassword(
                ChangePasswordRequest(
                    emailUser = mail,
                    genCode = code,
                    newPassword = binding.passwordtwo.text.toString(),
                    defaultPassword = defaultPassword
                )
            )
        }

    }


}
