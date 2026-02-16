package com.example.synapse.ui.presentation.fragments.leaderboard

import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.widget.LinearLayoutCompat
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.domain.leaderboard.dto.LeaderboardResponse
import com.example.synapse.R
import com.example.synapse.databinding.FragmentTopAppreciatedBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.leaderboard.adapters.TopAppreciatedAdapter
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.bottomsheet.BottomSheetDialog
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class LeaderBoardTopAppreciatedFragment :
    BaseFragment<FragmentTopAppreciatedBinding>(FragmentTopAppreciatedBinding::inflate) {

    @Inject
    lateinit var topAppreciatedAdapter: TopAppreciatedAdapter

    private val viewModel: LeaderboardViewModel by activityViewModels()

    private var appreciationList: LeaderboardResponse? = null


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        initDialogLoading()

        appreciationList?.clear()

        appreciationList = viewModel.itemsAppreciated

        setAppreciationAdapter(appreciationList)

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        binding.boutonBack.setOnClickListener {
            view.findNavController().popBackStack()
        }
        binding.cardFiltre.setOnClickListener {
            initPeriodBottomSheet()
        }
        binding.filtre.setOnClickListener {
            initPeriodBottomSheet()
        }

        collectAppreciated()

    }

    private fun setAppreciationAdapter(items: LeaderboardResponse?) {
        if (!topAppreciatedAdapter.hasObservers()) {
            topAppreciatedAdapter
        }
        if (items != null) {
            topAppreciatedAdapter.setData(items.toList())
        }
        topAppreciatedAdapter.notifyItemInserted(0)
        binding.recyclerView.apply {
            adapter = topAppreciatedAdapter
        }
    }

    fun initPeriodBottomSheet() {
        val periodDialog = BottomSheetDialog(requireContext())
        periodDialog.setContentView(R.layout.dialog_filtre_bottomsheet)
        val thisMonth = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_this_month)
        val lastMonth = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_last_month)
        val last3Months = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_last_3_months)

        thisMonth?.setOnClickListener {
            viewModel.getTopAppreciated(DateUtility.getCurrentMonthNumber(), DateUtility.getCurrentYear())
            Toast.makeText(requireContext(), requireContext().getString(R.string.this_month_toast_message), Toast.LENGTH_SHORT).show()
            periodDialog.dismiss()
        }
        lastMonth?.setOnClickListener {
            viewModel.getTopAppreciated(DateUtility.getCurrentMonthNumber() - 1, DateUtility.getCurrentYear())
            Toast.makeText(requireContext(), requireContext().getString(R.string.last_month_toast_message), Toast.LENGTH_SHORT).show()
            periodDialog.dismiss()
        }
        last3Months?.setOnClickListener {
            viewModel.getTopAppreciated(DateUtility.getCurrentMonthNumber() - 2, DateUtility.getCurrentYear())
            Toast.makeText(requireContext(), requireContext().getString(R.string.last_three_month_toast_message), Toast.LENGTH_SHORT).show()
            periodDialog.dismiss()
        }
        periodDialog.show()
    }

    fun collectAppreciated(){
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.appreciated.collect {
                    when (it) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            appreciationList?.clear()
                            appreciationList = it.data
                            //appreciationList!!.sortByDescending { it.numberPoint }
                            setAppreciationAdapter(appreciationList)
                            viewModel.itemsAppreciated = appreciationList
                            Timber.tag("itemsAppreciated").e(appreciationList.toString())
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
    }
}
