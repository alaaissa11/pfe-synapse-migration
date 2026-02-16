package com.example.synapse.ui.presentation.fragments.home

import android.content.Context
import android.os.Bundle
import android.view.View
import android.view.View.INVISIBLE
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.domain.notifications.model.Notification
import com.example.domain.objectives.model.Objective
import com.example.domain.points.dto.ResetPointsRequest
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.model.dto.UserLike
import com.example.data.authentification.local.LocalUser
import com.example.domain.user.authentification.model.User
import com.example.synapse.R
import com.example.synapse.databinding.FragmentHomeBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.comments.RecognitionCommentsFragment
import com.example.synapse.ui.presentation.fragments.home.adapters.NotificationsAdapter
import com.example.synapse.ui.presentation.fragments.home.adapters.ObjectivesAdapter
import com.example.synapse.ui.presentation.fragments.home.adapters.RecognitionsAdapter
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.CommentRecognitionListener
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.LikeRecognitionListener
import com.example.synapse.ui.presentation.fragments.recognition.adapters.ImagePreviewAdapter
import com.example.synapse.ui.presentation.fragments.recognition.adapters.UserLikesAdapter
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionImageListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionLikesItemListener
import com.example.synapse.ui.presentation.utils.DateUtility
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import com.example.synapse.ui.presentation.utils.MarginItemDecorationHorizontal
import com.google.android.material.bottomsheet.BottomSheetDialog
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class HomeFragment :
    BaseFragment<FragmentHomeBinding>(FragmentHomeBinding::inflate), RecognitionLikesItemListener, LikeRecognitionListener,
    CommentRecognitionListener, RecognitionImageListener {
    private val viewModel: HomeViewModel by activityViewModels()


    @Inject
    lateinit var notificationadapter: NotificationsAdapter
    private var notficationsList = ArrayList<Notification>()


    @Inject
    lateinit var recognitionadapter: RecognitionsAdapter
    private var recognitionsList = ArrayList<Recognition>()


    @Inject
    lateinit var objectivesAdapter: ObjectivesAdapter
    private var objectivesList = ArrayList<Objective>()
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        viewModel.getUserFromLocal(requireContext(), { user ->
            Timber.tag("HomeFragment|User").d(user.toString())
            initView(user)
        },{
            Timber.tag("HomeFragment|User").w("Error getting user")
        })
        collectFlows()
        //SynapseApplication.user?.let { initView(it) }
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                activity?.finish()
            }
        })
    }

    private fun initView(user : LocalUser){
        user.userId?.let {
            resetPoints(it)
            viewModel.getPoints(it)
            viewModel.getRecognitionFeed(it)
            viewModel.getObjective(it)
            viewModel.getNotificationFeed(it)
        }
        setNavigation(user)
    }
    private fun setNavigation(user : LocalUser) {
        binding.nom.text = user.prenom
        if (!user.profilePicture.isNullOrEmpty()){
            Glide.with(requireContext())
                .load(user.profilePicture)
                .placeholder(R.drawable.ic_icon_profil) // Image par défaut en cas de chargement
                .error(R.drawable.ic_icon_profil) // Image en cas d'échec
                .circleCrop() // Pour un affichage circulaire (si ShapeableImageView ne suffit pas)
                .into(binding.imageViewProfil)
        }else{
            binding.imageViewProfil.setImageResource(R.drawable.ic_icon_profil)
        }

        if (user.responsibilityLevel == "2") {
            binding.boutonSetAGoal.visibility = INVISIBLE
        }
        binding.imageViewProfil.setOnClickListener {
            view?.findNavController()?.navigate(R.id.action_homeFragment_to_profilFragment)
        }
        binding.seeAllNotif.setOnClickListener {
            view?.findNavController()?.navigate(R.id.action_homeFragment_to_notificationsFragment)
        }
        binding.seeAllRec.setOnClickListener {
            view?.findNavController()?.navigate(R.id.action_homeFragment_to_recognitionFragment)
        }
        binding.seeallGoals.setOnClickListener {
            if (user.responsibilityLevel == "2") {
                view?.findNavController()
                    ?.navigate(R.id.listGoalsCollabFragment2)
            } else {
                view?.findNavController()
                    ?.navigate(R.id.listofGoalsForManager)
            }
        }
        binding.boutonAddRecognition.setOnClickListener {
            view?.findNavController()
                ?.navigate(R.id.action_homeFragment_to_recognitionStepOneFragment)

        }
        binding.boutonSetAGoal.setOnClickListener {
            view?.findNavController()?.navigate(R.id.action_homeFragment_to_setAGoalCollaboratorSelector)
        }
        binding.boutonSingnUp.setOnClickListener {
            view?.findNavController()?.navigate(R.id.historyFragment)
        }
    }

    private fun setNotificationsAdapter(items: ArrayList<Notification>) {

        notificationadapter.setData(items)
        notificationadapter.notifyItemInserted(0)
        binding.recyclerViewNotifications.adapter = notificationadapter
        binding.recyclerViewNotifications.addItemDecoration(MarginItemDecorationHorizontal(10))

    }

    private fun setRecognitionsAdapter(items: ArrayList<Recognition>) {

        recognitionadapter.setData(items)
        recognitionadapter.setOnClickListener(this)
        recognitionadapter.setOnLikesClickListener(this)
        recognitionadapter.setOnCommentClickListener(this)
        recognitionadapter.setRecognitionImageListener(this)
        recognitionadapter.notifyItemInserted(0)
        binding.recyclerViewRecognitions.apply {
            adapter = recognitionadapter
        }
    }

    private fun seObjectivesAdapter(items: ArrayList<Objective>) {

        objectivesAdapter.setData(items)
        objectivesAdapter.notifyItemInserted(0)
        binding.recyclerViewObjectives.apply {
            adapter = objectivesAdapter
        }
    }
    private fun setnumberPointsText(points: Int) {
        binding.numberPointsText.text = points.toString()
    }
    private fun setnumberGiftedPointsText(points: Int) {
        binding.givePoints.text = requireContext().getString(R.string.nbr_points_to_give, points)
    }
    private fun setDateOfResetPoints() {
        val date = DateUtility.getDateTodayAtMidnight()
        PreferencesManager.getInstance(requireContext()).dateOfLastReset = date
    }

    private fun resetPoints(userid:String){

        val dateOfLastReset =  PreferencesManager.getInstance(requireContext()).dateOfLastReset
        val dateOfNextReset = DateUtility.getDateAfterOneDay(dateOfLastReset)

        /* if (dateOfNextReset <= System.currentTimeMillis())
        {
            viewModel.resetGiveablePoints(ResetPointsRequest(userid))
        } */
    }
    private fun collectFlows() {
        collectResetPointsFlow()
        collectPointsFlow()
        collectRecognitionfFeedFlow()
        collectObjectivesFlow()
        collectNotificationsFlow()
        collectLikeRecognitionFlow()
    }


    private fun collectResetPointsFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.reset.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            setDateOfResetPoints()
                        }
                        is BaseResult.Loading -> {

                        }
                        is BaseResult.ErrorWrongEntry -> {
                            showSnackbar(R.string.check_entries)
                        }
                        is BaseResult.ErrorUnknown -> {
                            showSnackbar(R.string.check_internet_login)
                        }
                        else -> {}
                    }
                }
            }
        }

    }
    private fun collectPointsFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.points.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            val collectedpoints = result.data.collectedPointsSum
                            val pointtoGive = result.data.giftedPointsSum
                            collectedpoints?.let {
                                SynapseApplication.sumPoints = it
                                setnumberPointsText(it)
                            }
                            pointtoGive?.let {
                                SynapseApplication.pointsToGive = it
                                setnumberGiftedPointsText(it)
                            }
                        }
                        is BaseResult.Loading -> {
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            showSnackbar(R.string.check_entries)
                        }
                        is BaseResult.ErrorUnknown -> {
                            showSnackbar(R.string.check_internet_login)
                        }
                        else -> {}
                    }
                }
            }
        }

    }

    private fun collectRecognitionfFeedFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.recognitionfeed.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            if (result.data.isNotEmpty()) {
                                recognitionsList = result.data
                                setRecognitionsAdapter(
                                    recognitionsList.take(5).toCollection(ArrayList())
                                )
                            }
                        }
                        is BaseResult.Loading -> {
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            showSnackbar(R.string.check_entries)
                        }
                        is BaseResult.ErrorUnknown -> {
                            showSnackbar(R.string.check_internet_login)
                        }
                        else -> {}
                    }
                }
            }
        }

    }

    private fun collectObjectivesFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.objective.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("objectives").e("Success")
                            if (result.data.isNotEmpty()) {
                                objectivesList = result.data
                                seObjectivesAdapter(
                                    objectivesList.take(3).toCollection(ArrayList())
                                )
                            }
                        }
                        is BaseResult.Loading -> {
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("objectives").e("ErrorWrongEntry")

                            showSnackbar(R.string.check_entries)
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("objectives").e("ErrorUnknown")
                            showSnackbar(R.string.check_internet_login)
                        }
                        else -> {}
                    }
                }
            }
        }

    }

    private fun collectNotificationsFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.notificationfeed.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            if (result.data.isNotEmpty()) {
                                notficationsList.clear()
                                result.data.forEach {
                                    context?.let { context -> setIconForNotification(context, it.type) }?.let{ pair ->
                                        val icon = pair.first
                                        val title = pair.second
                                        notficationsList.add(
                                            Notification(
                                                it.date, it.description, it.id, it.seen, it.type,
                                                icon = icon, title = title
                                            )
                                        )
                                    }
                                }
                                setNotificationsAdapter(
                                    notficationsList.asReversed().take(3).toCollection(ArrayList())
                                )
                            }
                        }
                        is BaseResult.Loading -> {
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            showSnackbar(R.string.check_entries)
                        }
                        is BaseResult.ErrorUnknown -> {
                            showSnackbar(R.string.check_internet_login)
                        }
                        else -> {}
                    }
                }
            }
        }
    }

    private fun collectLikeRecognitionFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.likeOrComment.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                        }
                        is BaseResult.Loading -> {
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            showSnackbar(R.string.check_entries)
                        }
                        is BaseResult.ErrorUnknown -> {
                            showSnackbar(R.string.check_internet_login)
                        }
                        else -> {}
                    }
                }
            }
        }
    }

    private fun setIconForNotification(context: Context, type: String?): Pair<Int, String> {
        var resIcon: Int = R.drawable.icon_arrow_image_yellow
        var title = context.getString(R.string.unknown)
        when (type) {
            ("G") -> {
                resIcon = R.drawable.icon_arrow_image_yellow
                title = context.getString(R.string.challenge)
            }
            ("R") -> {
                resIcon = R.drawable.ic_add_recognition
                title = context.getString(R.string.recognition)
            }
            ("CG") -> {
                resIcon = R.drawable.ic_blue_comment
                title = context.getString(R.string.comment)
            }
            ("CO") -> {
                resIcon = R.drawable.icon_arrow_image_yellow
                title = context.getString(R.string.challenge)
            }
            ("GA") -> {
                resIcon = R.drawable.ic_blue_gift
                title = context.getString(R.string.gift)
            }
            ("GR") -> {
                resIcon = R.drawable.ic_blue_gift
                title = context.getString(R.string.gift)

            }
            ("L") -> {
                resIcon = R.drawable.ic_red_heart
                title = context.getString(R.string.like)
            }
            ("C") -> {
                resIcon = R.drawable.ic_blue_comment
                title = context.getString(R.string.comment)
            }
            ("T") -> {
                resIcon = R.drawable.icon_arrow_image_yellow
                title = context.getString(R.string.challenge)
            }

        }
        return Pair(resIcon, title)

    }

    fun setLikedRecognitionView(position: Int) {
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
        /* viewModel.addOrLikeCommentaire(addCommentOrLikeRecognitionRequest) */
    }

    override fun clickOnLikes(position: Int) {
        val likes = recognitionsList[position].userLikesInfo
        if (likes != null) {
            if (likes.isNotEmpty()){
                showLikesDialog(likes)
            }
        }
    }

    override fun clickOnComment(position: Int) {
        Timber.tag("clickOnComment").e("clickOnComment")
        val recognition = recognitionsList[position]
        val dialog = RecognitionCommentsFragment(recognition)
        dialog.show(parentFragmentManager, "Comment")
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

        val adapter =ImagePreviewAdapter(imageList)
        recycler?.adapter = adapter

        dialog.show()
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
}
