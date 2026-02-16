package com.example.synapse.ui.presentation.fragments.leaderboard

import android.os.Bundle
import android.view.View
import android.view.View.VISIBLE
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.fragment.findNavController
import com.bumptech.glide.Glide
import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import com.example.synapse.R
import com.example.synapse.databinding.FragmentLeaderBoardBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber

@AndroidEntryPoint
class LeaderboardFragment :
    BaseFragment<FragmentLeaderBoardBinding>(FragmentLeaderBoardBinding::inflate) {

    private val viewModel: LeaderboardViewModel by activityViewModels()

    private var itemsGenerous: LeaderboardResponse? = null
    private var itemsAppreciated: LeaderboardResponse? = null

    private var appreciatedContainerViews = arrayListOf<View>()
    private var appreciatedImageViews = arrayListOf<ShapeableImageView>()
    private var appreciatedNameViews = arrayListOf<MaterialTextView>()
    private var appreciatedPointViews = arrayListOf<MaterialTextView>()

    private var generousContainerViews = arrayListOf<View>()
    private var generousImageViews = arrayListOf<ShapeableImageView>()
    private var generousNameViews = arrayListOf<MaterialTextView>()
    private var generousPointViews = arrayListOf<MaterialTextView>()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                activity?.finish()
            }
        })

        itemsGenerous?.clear()
        itemsAppreciated?.clear()
        viewModel.getTopAppreciated(DateUtility.getCurrentMonthNumber(), DateUtility.getCurrentYear())
        viewModel.getTopGenerous(DateUtility.getCurrentMonthNumber(), DateUtility.getCurrentYear())

        appreciatedContainerViews = arrayListOf(
            binding.relativeLayout22,
            binding.constraint2,
            binding.constraint322,
            binding.leaderCardIrrigationuyt,
            binding.cardIrrigation33
        )
        appreciatedImageViews = arrayListOf(
            binding.imageViewProfilwxc,
            binding.imageViewProfil2,
            binding.imageViewProfil322,
            binding.imageViewProfilazer,
            binding.imageViewProfilxcv
        )
        appreciatedNameViews = arrayListOf(
            binding.peername2222,
            binding.peername222,
            binding.peername3,
            binding.peernamewxcv,
            binding.peername789
        )
        appreciatedPointViews = arrayListOf(
            binding.points,
            binding.points222,
            binding.points3333,
            binding.mailwqa,
            binding.mail321
        )

        generousContainerViews = arrayListOf(
            binding.relativeLayout2233,
            binding.constraint23,
            binding.constraint32244,
            binding.cardIrrigationuyt74,
            binding.cardIrrigationuyt7489
        )
        generousImageViews = arrayListOf(
            binding.imageViewProfilwxc33,
            binding.imageViewProfil23,
            binding.imageViewProfil32244,
            binding.imageViewProfilazer74,
            binding.imageViewProfilazer7489
        )
        generousNameViews = arrayListOf(
            binding.peername222233,
            binding.peername2223,
            binding.peername344,
            binding.peernamewxcv74,
            binding.peernamewxcv7489
        )
        generousPointViews = arrayListOf(
            binding.points33,
            binding.points2223,
            binding.points333344,
            binding.mailwqa74,
            binding.mailwqa7489
        )

        collectLeaderboard()
        setNavigation()

    }

    fun setNavigation() {
        binding.seeAllTopAppreciated.setOnClickListener {
            val action =
                LeaderboardFragmentDirections.actionLeaderboardFragmentToLeaderBoardTopAppreciatedFragment2()
            findNavController().navigate(action)
        }
        binding.seeAllTopGenerous.setOnClickListener {
            val action =
                LeaderboardFragmentDirections.actionLeaderboardFragmentToLeaderBoardTopGenerousFragment()
            findNavController().navigate(action)
        }
    }

    fun collectLeaderboard() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.appreciated.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            itemsAppreciated = result.data
                            itemsAppreciated!!.sortByDescending { it.numberPoint }
                            viewModel.itemsAppreciated = itemsAppreciated
                            itemsAppreciated!!.forEachIndexed { index, item ->
                                if (index < 5) {
                                    item.let {
                                        appreciatedContainerViews[index].visibility = VISIBLE
                                        if (it.user?.nom?.isNotEmpty() == true) {
                                            appreciatedNameViews[index].text =
                                                "${it.user!!.prenom} ${it.user!!.nom}"
                                        }
                                        if (it.user?.photoProfile?.isNotEmpty() == true) {
                                            Glide.with(requireContext())
                                                .load(it.user?.photoProfile)
                                                .into(appreciatedImageViews[index])
                                        }else{
                                            appreciatedImageViews[index].setImageResource(R.drawable.ic_icon_profil)
                                        }
                                        if (it.numberPoint != null) {
                                            appreciatedPointViews[index].text =
                                                requireContext().getString(R.string.points_number, it.numberPoint)
                                        }
                                        if (index == 0) {
                                            appreciatedImageViews[index].setStrokeColorResource(R.color.yellow_profil)
                                        }else{
                                            appreciatedImageViews[index].setStrokeColorResource(R.color.main_secondary)
                                        }
                                    }
                                }

                            }
                            Timber.tag("itemsAppreciated").e(itemsAppreciated.toString())
                            viewModel._appreciated.value = BaseResult.NoContent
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

        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.generous.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            itemsGenerous = result.data
                            itemsGenerous!!.sortByDescending { it.numberPoint }
                            viewModel.itemsGenerous = itemsGenerous
                            itemsGenerous!!.forEachIndexed { index, item ->
                                if (index < 5) {
                                    item.let {
                                        generousContainerViews[index].visibility = VISIBLE
                                        if (it.user?.nom?.isNotEmpty() == true) {
                                            generousNameViews[index].text =
                                                "${it.user?.prenom} ${it.user?.nom}"
                                        }
                                        if (!it.user?.photoProfile.isNullOrEmpty()) {
                                            Glide.with(requireContext())
                                                .load(it.user?.photoProfile)
                                                .into(generousImageViews[index])
                                        }else{
                                            generousImageViews[index].setImageResource(R.drawable.ic_icon_profil)
                                        }
                                        if (it.numberPoint != null) {
                                            generousPointViews[index].text =
                                                requireContext().getString(R.string.points_number, it.numberPoint)
                                        }
                                        if (index == 0) {
                                            generousImageViews[index].setStrokeColorResource(R.color.yellow_profil)
                                        }else{
                                            generousImageViews[index].setStrokeColorResource(R.color.main_secondary)
                                        }
                                    }
                                }

                            }
                            Timber.tag("itemsGenerous").e(itemsGenerous.toString())
                            viewModel._generous.value = BaseResult.NoContent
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
}
