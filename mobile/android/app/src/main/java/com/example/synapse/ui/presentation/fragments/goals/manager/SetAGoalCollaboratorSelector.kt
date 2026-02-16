package com.example.synapse.ui.presentation.fragments.goals.manager

import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.core.os.bundleOf
import androidx.core.widget.doAfterTextChanged
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.synapse.R
import com.example.synapse.databinding.FragmenCollaboratorSelectorBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.CollaboratorsAdapter
import com.example.synapse.ui.presentation.fragments.recognition.Peer
import com.example.synapse.ui.presentation.fragments.recognition.listeners.PeerItemListener
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import java.util.ArrayList
import javax.inject.Inject

@AndroidEntryPoint
class SetAGoalCollaboratorSelector : BaseFragment<FragmenCollaboratorSelectorBinding>(FragmenCollaboratorSelectorBinding::inflate),
    PeerItemListener {

    private val viewModel: SetAGoalViewModel by activityViewModels()

    private var mSelectedPeer : Peer? = null
    private val recentlyRecognitionList = ArrayList<Peer>()
    private var filteredList = ArrayList<Peer>()

    @Inject
    lateinit var collaboratorsadapter: CollaboratorsAdapter

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        SynapseApplication.user?.userId?.let {
            viewModel.getListOfPeers(it)

        }
        collectListofPeers()
        setNavigation()
        filterByKeyWord()


    }

    fun setNavigation() {
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }

        binding.buttonContinue.setOnClickListener {
            if(mSelectedPeer == null) {
                showSnackbar(R.string.goal_messing_collaborator)
            }else{
                val bundle = bundleOf("selected_collaborator" to mSelectedPeer)

                view?.findNavController()?.navigate(R.id.action_setAGoalCollaboratorSelector_to_setAGoalFragment, bundle)
            }
        }
    }

    private fun collectListofPeers() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.listofpeers.collect {
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            val listofPeersRemote = it.data
                            listofPeersRemote.forEach { peer ->
                                if (peer.userId != SynapseApplication.user?.userId){
                                    recentlyRecognitionList.add(
                                        Peer(
                                            false,
                                            R.drawable.ic_icon_profil,
                                            peer.email,
                                            peer.function,
                                            peer.nom,
                                            peer.phoneNumber,
                                            peer.prenom,
                                            peer.role,
                                            peer.userId,
                                            peer.profilePicture
                                        )
                                    )
                                }

                            }
                            setPeersAdapter(recentlyRecognitionList)
                            filteredList.addAll(recentlyRecognitionList)
                            binding.layout.visibility = View.VISIBLE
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

    private fun filterByKeyWord() {
        binding.editTextSearch.doAfterTextChanged { text ->
            filteredList =
                recentlyRecognitionList.filter {
                    !it.prenom!!.isEmpty() || !it.nom!!.isEmpty()
                }.filter {
                    (it.prenom!!.startsWith(
                        text!!,
                        ignoreCase = true
                    )) || (it.nom!!.startsWith(text, ignoreCase = true))
                }.toCollection(ArrayList())
            if (filteredList.isNotEmpty()) {
                setPeersAdapter(filteredList as ArrayList<Peer>)
            }
        }
    }


    private fun setPeersAdapter(items: ArrayList<Peer>) {

        collaboratorsadapter.setData(items)
        collaboratorsadapter.setOnClickListener(this)
        collaboratorsadapter.notifyItemInserted(0)
        binding.recyclerViewPeers.apply {
            adapter = collaboratorsadapter
        }
    }

    override fun onPeerClicked(selectedPeer: Peer) {
        mSelectedPeer = selectedPeer
        Timber.tag("click on peer").e("click on peer")
    }
}
