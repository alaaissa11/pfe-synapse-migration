package com.example.synapse.ui.presentation.fragments.giftshop

import android.app.AlertDialog
import android.app.Dialog
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.Window
import android.widget.Button
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.GiftShopResponse
import com.example.synapse.R
import com.example.synapse.databinding.FragmentGiftshopBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.giftshop.adapters.GiftShopAdapter
import com.example.synapse.ui.presentation.fragments.giftshop.listeners.GiftShopListener
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class GiftShopFragment :
    BaseFragment<FragmentGiftshopBinding>(FragmentGiftshopBinding::inflate), GiftShopListener {

    private val viewModel: GiftShopViewModel by activityViewModels()
    private var currentUserPoints = 0
    @Inject
    lateinit var giftshopAdapter: GiftShopAdapter
    private var giftList = ArrayList<GiftShopResponse>()
    lateinit var dialogConfirmGift: Dialog

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        giftList.clear()
        viewModel.getListGift()
        collectGifts()
        collectDemandGift()
        binding.boutonBack.setOnClickListener {
            view.findNavController().popBackStack()
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })


    }


    private fun fetchUserPoints() {
        val userId = SynapseApplication.user?.userId ?: return
        viewModel.getPoints(userId, viewLifecycleOwner.lifecycle) { result ->
            when (result) {
                is BaseResult.Success -> {
                    currentUserPoints = result.data
                    giftshopAdapter.setUserPoints(currentUserPoints)
                }
                is BaseResult.ErrorUnknown -> {
                    Toast.makeText(requireContext(), "Erreur:", Toast.LENGTH_SHORT).show()
                }
                is BaseResult.Loading -> {
                    // Optionnel : afficher un loader
                }
            }
        }
    }


    private fun seObjectivesAdapter(items: ArrayList<GiftShopResponse>) {
        giftshopAdapter.setData(items.toList())
        giftshopAdapter.setOnClickListener(this)
        giftshopAdapter.notifyItemInserted(0)
        binding.recyclerView.apply {
            adapter = giftshopAdapter
        }
        fetchUserPoints()
    }

    private fun initializeDialogConfirmGiftShop(gift: GiftShopResponse) {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_confirmation_gift, null)
        dialogBuilder.setView(dialogView)
        dialogConfirmGift = dialogBuilder.create()
        dialogConfirmGift.requestWindowFeature(Window.FEATURE_NO_TITLE)
        dialogConfirmGift.window!!.setBackgroundDrawableResource(R.drawable.background_dialog)
        dialogConfirmGift.setCancelable(true)
        val confirmButton = dialogView.findViewById<Button>(R.id.yes)
        val dismissButton = dialogView.findViewById<Button>(R.id.no)
        val pointsTextBView = dialogView.findViewById<MaterialTextView>(R.id.points)
        pointsTextBView.text = gift.point.toString()
        confirmButton.setOnClickListener {
            viewModel.demandGift(SynapseApplication.user!!.userId!!, gift.id, "1")
        }
        dismissButton.setOnClickListener {
            dialogConfirmGift.dismiss()
        }
    }

    override fun clickonGiftShop(position: Int) {
        val gift = giftshopAdapter.getGift(position)
        initializeDialogConfirmGiftShop(gift)
        dialogConfirmGift.show()
    }

    fun collectGifts() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.giftList.collect {
                    when (it) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            giftList = it.data
                            seObjectivesAdapter(giftList)
                            Timber.tag("gifts").e(giftList.toString())
                            viewModel._giftList.value = BaseResult.NoContent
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

    fun collectDemandGift() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.demandGift.collect {
                    when (it) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            showSnackbar(R.string.gift_success)
                            Timber.tag("demand").e(it.data.toString())
                            viewModel._demandGift.value = BaseResult.NoContent
                            val action =
                                GiftShopFragmentDirections.actionGiftShopFragmentToHomeFragment()
                            findNavController().navigate(action)
                            dialogConfirmGift.dismiss()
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
