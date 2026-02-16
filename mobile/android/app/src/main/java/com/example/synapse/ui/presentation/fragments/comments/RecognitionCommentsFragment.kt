package com.example.synapse.ui.presentation.fragments.comments

import android.os.Bundle
import android.view.View
import androidx.appcompat.content.res.AppCompatResources
import androidx.core.widget.doAfterTextChanged
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.bumptech.glide.Glide
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.model.dto.Comment
import com.example.synapse.R
import com.example.synapse.databinding.FragmentCommentsBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseSheetDialogFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class RecognitionCommentsFragment(val recognition : Recognition) :
    BaseSheetDialogFragment<FragmentCommentsBinding>(FragmentCommentsBinding::inflate) {

    private val viewModel: RecognitionCommentsViewModel by activityViewModels()

    @Inject
    lateinit var commentsAdapter: CommentsAdapter
    private var recognitionsList = ArrayList<Comment>()
    // private val viewModel: RecognitionCommentsViewModel by activityViewModels()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        setViews()
        colllectFlows()
    }

    private fun colllectFlows() {
        collectCommentRecognitionFlow()
    }

    private fun collectCommentRecognitionFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.likeOrComment.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("recognitionsList2").e(recognitionsList.size.toString())
                            fillListofComments()
                            recognitionsList.add(
                                Comment(
                                    "", "Comment", binding.commentEditText.text.toString(),
                                    "c", SynapseApplication.user?.profilePicture,
                                    SynapseApplication.user?.nom,
                                    SynapseApplication.user?.prenom
                                )
                            )
                            setRecognitionsAdapter(recognitionsList)
                            reinitializeButton()
                            viewModel._likeOrComment.value = BaseResult.NoContent
                            dialogLoading.dismiss()
                        }
                        is BaseResult.Loading -> {
                            dialogLoading.show()
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            showSnackbar(R.string.check_entries)
                            dialogLoading.dismiss()
                        }
                        is BaseResult.ErrorUnknown -> {
                            showSnackbar(R.string.check_internet_login)
                            dialogLoading.dismiss()
                        }
                        else -> {}
                    }
                }
            }
        }

    }


    private fun setClickOnButton() {
        binding.comment.setOnClickListener {
            val comment = binding.commentEditText.text.toString()
            viewModel.addOrLikeCommentaire(
                AddCommentOrLikeRecognitionRequest(
                    recognition = recognition.id,
                    sender = SynapseApplication.user?.userId,
                    isLike = false,
                    comment = comment
                )
            )
        }

    }

    fun reinitializeButton() {
        binding.commentEditText.setText("")
        binding.commentEditText.clearFocus()
        binding.comment.isEnabled = false
        binding.comment.setImageDrawable(
            AppCompatResources.getDrawable(
                requireContext(),
                R.drawable.ic_grey_comment
            )
        )
    }

    fun setViews() {
        binding.fragmentCommentTitle.text = requireContext().getString(R.string.nbr_comments, recognition.comments?.size?:0)
        val user = SynapseApplication.user
        if (!user?.profilePicture.isNullOrEmpty()){
            Glide.with(requireContext())
                .asBitmap()
                .load(user?.profilePicture)
                .into(binding.imageView2)
        }
        fillListofComments()
        setRecognitionsAdapter(recognitionsList)
        listenOnTextChangedEditText()
        setClickOnButton()
    }

    private fun fillListofComments() {
        val comments = recognition.comments
        comments?.forEach {
            recognitionsList.add(Comment(it.date, it.code, it.comment, it.libelle, it.pictureUrl, it.nom, it.prenom))
        }
    }

    private fun listenOnTextChangedEditText() {
        binding.commentEditText.doAfterTextChanged {
            if (it.toString().isNotEmpty()) {
                binding.comment.isEnabled = true
                binding.comment.setImageDrawable(
                    AppCompatResources.getDrawable(
                        requireContext(),
                        R.drawable.ic_send_blue
                    )
                )
            } else {
                binding.comment.isEnabled = false
                binding.comment.setImageDrawable(
                    AppCompatResources.getDrawable(
                        requireContext(),
                        R.drawable.ic_grey_comment
                    )
                )
            }
        }

    }

    private fun setRecognitionsAdapter(items: ArrayList<Comment>) {
        Timber.tag("recognitionsList3").e(recognitionsList.size.toString())
        commentsAdapter.setData(items)
        commentsAdapter.notifyItemInserted(0)
        binding.recyclerViewRecognitions.apply {
            adapter = commentsAdapter
        }
    }
}
