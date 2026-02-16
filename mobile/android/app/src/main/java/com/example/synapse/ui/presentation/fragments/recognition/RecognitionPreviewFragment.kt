package com.example.synapse.ui.presentation.fragments.recognition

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
import com.bumptech.glide.Glide
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddRecognitionRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentPreviewRecognitionBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber

@AndroidEntryPoint
class RecognitionPreviewFragment :
    BaseFragment<FragmentPreviewRecognitionBinding>(FragmentPreviewRecognitionBinding::inflate) {
    lateinit var dialogConfirmAddRecognition: Dialog
    private val viewModel: RecognitionPreviewViewModel by activityViewModels()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setViews()
        setNavigation()
    }

    private fun setViews() {
        val peers = getPeersFromArgument()
        val recognition = getRecognitionFromArgument()
        peers?.forEach {
            Timber.tag("peers").e(it.toString())
        }
        val user = SynapseApplication.user
        if (!user?.profilePicture.isNullOrEmpty()){
            Glide.with(requireContext())
                .load(user?.profilePicture)
                .into(binding.imageView27)
        }
        if (!peers?.get(0)?.profilePicture.isNullOrEmpty()){
            peers?.get(0)?.profilePicture.let {
                Glide.with(requireContext())
                    .load(it)
                    .into(binding.imageView2)
            }
        }
        binding.typeRecognition.text = getRecognitionType()
        binding.nomUser.text = "${peers?.get(0)?.prenom} ${peers?.get(0)?.nom}"
        binding.points.text =
            "${requireContext().getString(R.string.recieved)} ${recognition?.points.toString()}"
        binding.sender.text = "${SynapseApplication.user?.prenom} ${SynapseApplication.user?.nom}"
        binding.date.text = requireContext().getString(R.string.now)

        if (!peers.isNullOrEmpty()){
            binding.tvOthers.text = getString(R.string.nbr_others, peers.size-1)
            binding.tvPeersNumber.text = "+${peers.size-1}"
        }

        binding.textView2p79.text = getString(R.string.nbr_photos, recognition?.files?.size?:0)

        if(!recognition?.comment.isNullOrEmpty()){
            binding.textView2p7.text = getString(R.string.nbr_comments, 1)
        }
    }

    private fun setNavigation() {
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }
        binding.boutonConfirm.setOnClickListener {
            initDialogConfirmAddRecognition()
            dialogConfirmAddRecognition.show()
        }
    }

    private fun getRecognitionFromArgument(): AddRecognitionRequest? {
        var addRecognitionRequest: AddRecognitionRequest? = null
        arguments?.let {
            addRecognitionRequest =
                RecognitionPreviewFragmentArgs.fromBundle(it).addRecognitionRequest
        }
        return addRecognitionRequest
    }

    private fun getPeersFromArgument(): Array<Peer>? {
        var listofPeers: Array<Peer>? = null
        arguments?.let {
            listofPeers = RecognitionPreviewFragmentArgs.fromBundle(it).selectedPeers
        }
        return listofPeers
    }

    private fun getRecognitionType() : String? {
        return arguments?.let {
            RecognitionPreviewFragmentArgs.fromBundle(it).recognitionType
        }
    }

    private fun initDialogConfirmAddRecognition() {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_confirm_add_recognition, null)
        dialogBuilder.setView(dialogView)
        dialogConfirmAddRecognition = dialogBuilder.create()
        dialogConfirmAddRecognition.requestWindowFeature(Window.FEATURE_NO_TITLE)
        dialogConfirmAddRecognition.window!!.setBackgroundDrawableResource(R.drawable.background_dialog)
        dialogConfirmAddRecognition.setCancelable(true)
        val confirmButton = dialogView.findViewById<Button>(R.id.yes)
        val dismissButton = dialogView.findViewById<Button>(R.id.no)
        confirmButton.setOnClickListener {
            dialogConfirmAddRecognition.dismiss()
            initDialogLoading()
            val addRecognition = getRecognitionFromArgument()
            Timber.tag("addRecognition").e(addRecognition.toString())
            addRecognition?.let {
                viewModel.addRecognition(
                    it
                )
                collectAddRecognition()
            }

        }
        dismissButton.setOnClickListener {
            dialogConfirmAddRecognition.dismiss()
        }
    }

    private fun collectAddRecognition() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.addrecognition.collect { it ->
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            dialogLoading.dismiss()
                            showSnackbar(R.string.rec_added_succesfuly)

                            view?.findNavController()
                                ?.navigate(R.id.action_recognitionPreviewFragment_to_homeFragment)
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
                            Timber.tag("Init").e("Init")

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

}
