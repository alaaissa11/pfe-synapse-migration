package com.example.synapse.ui.presentation.fragments.history.gifts

import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.appcompat.widget.LinearLayoutCompat
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.example.domain.common.BaseResult
import com.example.domain.giftshop.dto.Gift
import com.example.synapse.R
import com.example.synapse.databinding.FragmentGiftsBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.history.gifts.adapters.GiftsAdapter
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import com.google.android.material.bottomsheet.BottomSheetDialog
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class GiftsFragment : BaseFragment<FragmentGiftsBinding>(FragmentGiftsBinding::inflate) {

    @Inject
    lateinit var giftsAdapter: GiftsAdapter
    private var giftsList = ArrayList<Gift>()
    private val viewModel: GiftsViewModel by activityViewModels()


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        giftsList.clear()
        initDialogLoading()
        collectPointsFlow()
        setHistoryGiftAdapter(giftsList)

        binding.cardPeriod.setOnClickListener {
            initPeriodBottomSheet()
        }
        binding.ivPeriod.setOnClickListener {
            initPeriodBottomSheet()
        }
    }

    private fun collectPointsFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.historygift.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("gifts").e(result.data.toString())
                            if (result.data.isNotEmpty()) {
                                giftsList = result.data
                                setHistoryGiftAdapter(giftsList)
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


    private fun setHistoryGiftAdapter(items: ArrayList<Gift>) {

        giftsAdapter.setData(items)
        giftsAdapter.notifyItemInserted(0)
        binding.recyclerViewGifts.adapter = giftsAdapter
        binding.recyclerViewGifts.addItemDecoration(MarginItemDecoration(0))

    }

    fun initPeriodBottomSheet() {
        val periodDialog = BottomSheetDialog(requireContext())
        periodDialog.setContentView(R.layout.dialog_period_bottomsheet)
        val thisWeek = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_this_week)
        val lastMonth = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_last_month)
        val last3Months = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_last_3_months)

        thisWeek?.setOnClickListener {
            Toast.makeText(requireContext(), requireContext().getString(R.string.this_week_toast_message), Toast.LENGTH_SHORT).show()
            periodDialog.dismiss()
        }
        lastMonth?.setOnClickListener {
            Toast.makeText(requireContext(), requireContext().getString(R.string.last_month_toast_message), Toast.LENGTH_SHORT).show()
            periodDialog.dismiss()
        }
        last3Months?.setOnClickListener {
            Toast.makeText(requireContext(), requireContext().getString(R.string.last_three_month_toast_message), Toast.LENGTH_SHORT).show()
            periodDialog.dismiss()
        }
        periodDialog.show()
    }

}
