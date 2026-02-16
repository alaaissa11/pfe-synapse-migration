package com.example.synapse.ui.presentation.fragments.recognition

import android.app.AlertDialog
import android.app.Dialog
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.View.VISIBLE
import android.view.Window
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.widget.AppCompatTextView
import androidx.core.widget.doAfterTextChanged
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Badge
import com.example.synapse.R
import com.example.synapse.databinding.FragmentAddRecognitionBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.profil.ProfilViewModel
import com.example.synapse.ui.presentation.fragments.profil.adapters.BadgeAdapter
import com.example.synapse.ui.presentation.fragments.recognition.listeners.PeerItemListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.PeerProfileItemListener
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import com.google.android.material.button.MaterialButton
import com.google.android.material.imageview.ShapeableImageView
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class RecognitionStepOneFragment :
    BaseFragment<FragmentAddRecognitionBinding>(FragmentAddRecognitionBinding::inflate),
    PeerItemListener, PeerProfileItemListener {
    private val viewModel: RecognitionStepOneViewModel by activityViewModels()
    private val profileViewModel: ProfilViewModel by activityViewModels()

    @Inject
    lateinit var recentlyRecognitionAdapter: RecentlyRecognizedPeersAdapter
    private val recentlyRecognitionList = ArrayList<Peer>()

    @Inject
    lateinit var badgeAdapter: BadgeAdapter
    private var badgesList = ArrayList<Badge>()

    lateinit var dialogPeerProfile: Dialog

    @Inject
    lateinit var peersadapter: PeersAdapter
    private val peersList = ArrayList<Peer>()

    private val selectedPeersListIDs = ArrayList<Peer>()

    private var peer: Peer? = null

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        recentlyRecognitionList.clear()
        peersList.clear()
        //filteredList.clear()
        selectedPeersListIDs.clear()
        initDialogLoading()
        SynapseApplication.user?.userId?.let {
            //viewModel.getListOfPeers(it)

        }
        viewModel.getRecentlyRecognized()
        viewModel.getAllUsers()
        collectRecentlyRecognized()
        setNavigation()

        setRecentAdapter(recentlyRecognitionList)
        setPeersAdapter(peersList)

        filterByKeyWord()
    }

    fun setNavigation() {
        binding.boutonSubmit.setOnClickListener {
            Timber.tag("array").e(selectedPeersListIDs.toString())
            if (selectedPeersListIDs.isNotEmpty()) {
                val action =
                    RecognitionStepOneFragmentDirections.actionRecognitionStepOneFragmentToRecognitionStepTwoFragment(
                        selectedPeersListIDs.toTypedArray()
                    )
                view?.findNavController()
                    ?.navigate(action)
            } else {
                showSnackbar(R.string.please_select_a_peer)
            }

        }
        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
    }

    private fun collectRecentlyRecognized() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.recentlyRecognized.collect {
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            recentlyRecognitionList.clear()
                            val listofPeersRemote = it.data
                            listofPeersRemote.take(5).forEach { peer ->
                                recentlyRecognitionList.add(
                                    Peer(
                                        false,
                                        userId = peer.userId,
                                        nom = peer.nom,
                                        prenom = peer.prenom,
                                        profilePicture = peer.photoProfile,
                                    )
                                )
                            }
                            setRecentAdapter(recentlyRecognitionList)
                            viewModel._recentlyRecognized.value = BaseResult.Init
                            collectAllUsers()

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

    private fun collectAllUsers() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.allUsers.collect { it ->
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            val listofPeersRemote = it.data
                            peersList.clear()
                            listofPeersRemote.forEach { peer ->
                                if (peer.userId != SynapseApplication.user?.userId){
                                    peersList.add(
                                        Peer(
                                            false,
                                            userId = peer.userId,
                                            nom = peer.nom,
                                            prenom = peer.prenom,
                                            profilePicture = peer.photoProfile,
                                            email = peer.email,
                                            role = peer.bio,
                                            phoneNumber = peer.function.description

                                        )
                                    )
                                }

                            }
                            setPeersAdapter(peersList)
                            //peersList.addAll(usersList)
                            viewModel._allUsers.value = BaseResult.Init
                            binding.layout.visibility = VISIBLE
                            dialogLoading.dismiss()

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

    private fun collectBadgesFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                profileViewModel.badges.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            badgesList = result.data
                            dialogLoading.dismiss()
                            initiDialogProfile(peer!!, badgesList)
                            if (!dialogPeerProfile.isShowing)
                                dialogPeerProfile.show()
                            profileViewModel._badges.value = BaseResult.NoContent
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
                    }
                }
            }
        }

    }

    private fun setRecentAdapter(items: ArrayList<Peer>) {

        recentlyRecognitionAdapter.setData(items)
        recentlyRecognitionAdapter.notifyItemInserted(0)
        binding.recyclerViewRecentPeers.apply {
            adapter = recentlyRecognitionAdapter
            setHasFixedSize(true)
            addItemDecoration(MarginItemDecoration(1))
        }
    }

    private fun setPeersAdapter(items: ArrayList<Peer>) {
        peersadapter.setData(items)
        peersadapter.setOnClickListener(this)
        peersadapter.setOnProfileClickListener(this)
        peersadapter.notifyItemInserted(0)
        binding.recyclerViewPeers.apply {
            adapter = peersadapter
            setHasFixedSize(true)
            addItemDecoration(MarginItemDecoration(1))
        }
    }

    private fun filterByKeyWord() {
        binding.editTextSearch.doAfterTextChanged { text ->
            val filteredList =
                peersList.filter {
                    it.nom!!.isNotEmpty() || it.prenom!!.isNotEmpty()
                }.filter {
                    (it.prenom!!.contains(
                        text!!,
                        ignoreCase = true
                    )) || (it.nom!!.contains(text, ignoreCase = true))
                }.toCollection(ArrayList())
            setPeersAdapter(filteredList)
        }
    }

    private fun initiDialogProfile(peer: Peer, badges: ArrayList<Badge>) {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_peer_profile, null)
        dialogBuilder.setView(dialogView)
        dialogPeerProfile = dialogBuilder.create()
        dialogPeerProfile.requestWindowFeature(Window.FEATURE_NO_TITLE)
        dialogPeerProfile.window!!.setBackgroundDrawableResource(R.drawable.background_dialog)
        dialogPeerProfile.setCancelable(true)
        val dismissButton = dialogView.findViewById<MaterialButton>(R.id.no)
        val peerName = dialogView.findViewById<AppCompatTextView>(R.id.tv_name)
        val peerFunc = dialogView.findViewById<AppCompatTextView>(R.id.tv_function)
        val peerBio = dialogView.findViewById<AppCompatTextView>(R.id.tv_bio)
        val peerPic = dialogView.findViewById<ShapeableImageView>(R.id.iv_profil)
        val peerBadges = dialogView.findViewById<RecyclerView>(R.id.rv_peer_badges)

        badgeAdapter.setData(badges)
        badgeAdapter.notifyItemInserted(0)
        peerBadges.apply {
            adapter = badgeAdapter
        }

        peerName.text = "${peer.nom} ${peer.prenom}"

        if (!peer.phoneNumber.isNullOrEmpty())
            peerFunc.text = peer.phoneNumber

        if (!peer.role.isNullOrEmpty())
            peerBio.text = peer.role.toString()

        if (!peer.profilePicture.isNullOrEmpty()){
            Glide.with(requireContext())
                .load(peer.profilePicture)
                .into(peerPic)
        }

        dismissButton.setOnClickListener {
            dialogPeerProfile.dismiss()
        }
    }

    override fun onPeerClicked(selectedPeer: Peer) {
        if (selectedPeersListIDs.contains(selectedPeer)) {
            selectedPeersListIDs.remove(selectedPeer)
        } else {
            selectedPeersListIDs.add(selectedPeer)
        }
        // if selectyed peers list already has the element and the user clicks on it , it becomes unselected so we must remove it from the
        // list otherwise we keep it in the list
        Timber.tag("click on peer").e("click on peer")
    }

    override fun clickOnProfile(position: Int) {
        peer = peersadapter.getParcelle(position)
        profileViewModel.getBadges(peer?.userId!!)
        collectBadgesFlow()
    }
}
