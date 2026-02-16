package com.example.synapse.ui.presentation.fragments.recognition

import android.app.AlertDialog
import android.app.Dialog
import android.graphics.Rect
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.Window
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import androidx.recyclerview.widget.RecyclerView
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.model.dto.Recepiant
import com.example.domain.recognition.model.dto.UserLike
import com.example.synapse.R
import com.example.synapse.databinding.FragmentRecognitionsBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.comments.RecognitionCommentsFragment
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.CommentRecognitionListener
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.LikeRecognitionListener
import com.example.synapse.ui.presentation.fragments.recognition.adapters.ImagePreviewAdapter
import com.example.synapse.ui.presentation.fragments.recognition.adapters.OtherRecepiantsAdapter
import com.example.synapse.ui.presentation.fragments.recognition.adapters.RecognitionFeedAdapter
import com.example.synapse.ui.presentation.fragments.recognition.adapters.UserLikesAdapter
import com.example.synapse.ui.presentation.fragments.recognition.listeners.OtherRecepiantsItemListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionImageListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionLikesItemListener
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import com.google.android.material.bottomsheet.BottomSheetDialog
import com.google.android.material.textview.MaterialTextView
import timber.log.Timber
import javax.inject.Inject


abstract class RecognitionFragment :
    BaseFragment<FragmentRecognitionsBinding>(FragmentRecognitionsBinding::inflate),
    LikeRecognitionListener, CommentRecognitionListener, OtherRecepiantsItemListener, RecognitionLikesItemListener,
    RecognitionImageListener {

    abstract val entranceType : @EntranceType Int

    @Inject
    lateinit var recognitionadapter: RecognitionFeedAdapter
    private var recognitionsList = ArrayList<Recognition>()
    @Inject
    lateinit var otherRecepiantsAdapter: OtherRecepiantsAdapter

    private var recepiantsList = ArrayList<Recepiant>()

    lateinit var dialogOtherRecepiants: Dialog

    private val viewModel: RecognitionViewModel by activityViewModels()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                if(entranceType == EntranceType.ENTRANCE_TYPE_HOME){
                    findNavController().popBackStack()
                }else{
                    activity?.finish()
                }
            }
        })
        setNavigation()
        initDialogLoading()
        SynapseApplication.user?.userId?.let {
            viewModel.getRecognitionFeed(it, this.lifecycle){ result ->
                when (result) {
                    is BaseResult.Success -> {
                        Timber.tag("Recognition").e(result.data.toString())
                        if (result.data.isNotEmpty()) {
                            recognitionsList = result.data
                            setRecognitionsAdapter(recognitionsList)
                        }
                        dialogLoading.dismiss()
                    }
                    is BaseResult.Loading -> {
                        dialogLoading.show()
                    }else -> {
                        dialogLoading.dismiss()
                    }
                }
            }
        }
        recognitionsList.clear()
        //collectRecognitionfFeedFlow()
    }

    private fun setNavigation() {

        if(entranceType == EntranceType.ENTRANCE_TYPE_HOME){
            binding.boutonBack.setOnClickListener {
                findNavController().popBackStack()
            }
            binding.boutonBack.visibility = View.VISIBLE
        }else {
            binding.boutonBack.setOnClickListener(null)
            binding.boutonBack.visibility = View.GONE
        }

        binding.addRecognition.setOnClickListener {
            val res = if(entranceType == EntranceType.ENTRANCE_TYPE_HOME){
                R.id.action_recognitionFragment_to_recognitionStepOneFragment
            }else{
                R.id.action_recognitionFragment_to_recognitionStepOneFragment
            }
            view?.findNavController()
                ?.navigate(res)
        }
    }

    private fun setRecognitionsAdapter(items: ArrayList<Recognition>) {

        recognitionadapter.setData(items)
        recognitionadapter.setOnClickListener(this)
        recognitionadapter.setOnCommentClickListener(this)
        recognitionadapter.setOnOtherClickListener(this)
        recognitionadapter.setOnLikesClickListener(this)
        recognitionadapter.setRecognitionImageListener(this)
        recognitionadapter.notifyItemInserted(0)
        binding.recyclerViewRecognitions.apply {
            adapter = recognitionadapter
            addItemDecoration(MarginItemDecoration(1))
        }
    }

    private fun initiDialogRecepiants(items: List<Recepiant>) {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_other_recepiants, null)
        dialogBuilder.setView(dialogView)
        dialogOtherRecepiants = dialogBuilder.create()
        dialogOtherRecepiants.requestWindowFeature(Window.FEATURE_NO_TITLE)
        dialogOtherRecepiants.window!!.setBackgroundDrawableResource(R.drawable.background_dialog_grey)
        dialogOtherRecepiants.setCancelable(true)
        val rvOthers = dialogView.findViewById<RecyclerView>(R.id.recyclerView_others)

        otherRecepiantsAdapter.setData(items)
        otherRecepiantsAdapter.notifyItemInserted(0)
        rvOthers.apply {
            adapter = otherRecepiantsAdapter
            addItemDecoration(MarginItemDecoration(1))
        }

    }

    private fun showLikesDialog(items: List<UserLike>) {

        val dialog =  BottomSheetDialog(requireContext())
        dialog.setContentView(R.layout.dialog_user_likes)
        val titleTv = dialog.findViewById<MaterialTextView>(R.id.tv_number_likes)
        val recycler = dialog.findViewById<RecyclerView>(R.id.recyclerView_others)
        titleTv?.text = requireContext().getString(R.string.nbr_likes_dialog, items.size)

        recycler?.setHasFixedSize(true)
        recycler?.addItemDecoration(MarginItemDecoration(1))

        val adapter = UserLikesAdapter(items)
        recycler?.adapter = adapter

        dialog.show()

    }

    private fun setLikedRecognitionView(position: Int) {
        recognitionsList[position].isLiked = true
        recognitionsList[position].nbrLikes = recognitionsList[position].nbrLikes.plus(1)
        recognitionadapter.notifyItemChanged(position)
    }

    override fun clickOnlikeRecognition(position: Int) {
        Timber.tag("clickOnlikeRecognition").e("clickOnlikeRecognition")
        val idSender = SynapseApplication.user?.userId
        val recognition = recognitionsList[position]
        val addCommentOrLikeRecognitionRequest = AddCommentOrLikeRecognitionRequest(
            isLike = true, sender = idSender, recognition = recognition.id
        )
        setLikedRecognitionView(position)
        viewModel.addOrLikeCommentaire(addCommentOrLikeRecognitionRequest)
    }

    override fun clickOnComment(position: Int) {
        Timber.tag("clickOnComment").e("clickOnComment")
        val recognition = recognitionsList[position]

        val dialog = RecognitionCommentsFragment(recognition)
        dialog.show(parentFragmentManager, "Comment")
    }

    override fun onClickOther(position: Int) {
        activity?.let{ activity ->
            val recipients = recognitionsList[position].recepiants
            if (recipients != null) {
                Timber.tag("recipient").e(recipients.toString())
                initiDialogRecepiants(recipients)
                dialogOtherRecepiants.show()
                val displayRectangle = Rect()
                val window = activity.window

                window.decorView.getWindowVisibleDisplayFrame(displayRectangle)
                if (recipients.size > 3){
                    dialogOtherRecepiants.window?.setLayout(
                        (displayRectangle.width() *
                                0.9f).toInt(), (displayRectangle.height() * 0.6f).toInt()
                    )
                }

            }
        }
    }

    override fun clickOnLikes(position: Int) {
        activity?.let{ activity ->
            val likes = recognitionsList[position].userLikesInfo
            if (likes != null) {
                if (likes.isNotEmpty()){
                    showLikesDialog(likes)
                }
            }
        }
    }

    override fun clickOnImage(position: Int) {
        Timber.tag("clickOnImage").e("clickOnImage")
        val recognition = recognitionsList[position]
        showImagePreview(recognition.urlFiles!!)
    }

    private fun showImagePreview(imageList: List<String>){

        if (imageList.isEmpty()) return

        val dialog =  BottomSheetDialog(requireContext())
        dialog.setContentView(R.layout.dialog_image_preview)
        val titleTv = dialog.findViewById<MaterialTextView>(R.id.dialog_preview_title)
        val recycler = dialog.findViewById<RecyclerView>(R.id.dialog_preview_list)
        titleTv?.text = requireContext().getString(R.string.nbr_photos, imageList.size)

        recycler?.setHasFixedSize(true)
        recycler?.addItemDecoration(MarginItemDecoration(1))

        val adapter = ImagePreviewAdapter(imageList)
        recycler?.adapter = adapter

        dialog.show()
    }
}
