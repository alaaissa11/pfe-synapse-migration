package com.example.synapse.ui.presentation.fragments.profil

import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.bumptech.glide.Glide
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Badge
import com.example.synapse.R
import com.example.synapse.databinding.FragmentProfileBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.profil.adapters.BadgeAdapter
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class ProfilFragment :
    BaseFragment<FragmentProfileBinding>(FragmentProfileBinding::inflate) {

    private val viewModel: ProfilViewModel by activityViewModels()


    @Inject
    lateinit var badgeadapter: BadgeAdapter
    private var badgesList = ArrayList<Badge>()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setView()
        SynapseApplication.user?.userId?.let {
            initDialogLoading()
            viewModel.getBadges(it)
            collectBadgesFlow()
        }
    }

    private fun setNavigation() {
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        binding.editprofil.setOnClickListener {
            view?.findNavController()?.navigate(R.id.editProfilFragment2)
        }
        binding.cardRedeemPoints.setOnClickListener {
            view?.findNavController()?.navigate(R.id.giftShopFragment)
        }
        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }
    }

    private fun collectBadgesFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.badges.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            if (result.data.isNotEmpty()) {
                                badgesList = result.data
                                setRecognitionsAdapter(badgesList)
                            }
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
                    }
                }
            }
        }

    }

    private fun setView() {
        val user = SynapseApplication.user

        Timber.tag("profilpic").e(user?.profilePicture)
        if (!user?.profilePicture.isNullOrEmpty()){
            Glide.with(requireContext())
                .load(user?.profilePicture)
                .into(binding.imageProfil)
        }

        binding.nom.text = user?.prenom.plus(" ").plus(user?.nom)
        binding.mail.text = user?.description
        binding.ptstogive.text = SynapseApplication.pointsToGive.toString()
        binding.ptstospend.text = SynapseApplication.sumPoints.toString()
        binding.bio.text = user?.bio
        setNavigation()
    }

    private fun setRecognitionsAdapter(items: ArrayList<Badge>) {

        badgeadapter.setData(items)
        badgeadapter.notifyItemInserted(0)
        binding.recyclerViewNotifications.apply {
            adapter = badgeadapter
        }
    }

}
