package com.example.synapse.ui.presentation.fragments.history.points

import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.appcompat.widget.LinearLayoutCompat
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.example.domain.common.BaseResult
import com.example.domain.points.History
import com.example.synapse.R
import com.example.synapse.databinding.FragmentPointsBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.history.points.adapters.PointsAdapter
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.bottomsheet.BottomSheetDialog
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject
import com.example.synapse.ui.presentation.fragments.history.points.PointsViewModel

@AndroidEntryPoint
class PointsFragment : BaseFragment<FragmentPointsBinding>(FragmentPointsBinding::inflate) {

    @Inject
    lateinit var pointsAdapter: PointsAdapter
    private var pointsList = ArrayList<History>()
    private var sortedPointsList = ArrayList<History>()

    private val viewModel: PointsViewModel by activityViewModels()


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        pointsList.clear()

        SynapseApplication.user?.userId?.let {
            viewModel.getHistoryFeed(it) // 'it' fonctionne ici
        }

        initDialogLoading()
        collectPointsFlow()
        setViews()
    }


    fun setViews() {
        binding.periodContainer.setOnClickListener {
            initPeriodBottomSheet()
        }
        binding.ivPeriod.setOnClickListener {
            initPeriodBottomSheet()
        }
        binding.typeContainer.setOnClickListener {
            initTypeBottomSheet()
        }
        binding.ivType.setOnClickListener {
            initTypeBottomSheet()
        }
    }

    private fun collectPointsFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.historyfeed.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            if (result.data.isNotEmpty()) {
                                pointsList = result.data
                                setNotificationsAdapter(pointsList)
                            }
                            viewModel._historyfeed.value = BaseResult.NoContent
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



    private fun setNotificationsAdapter(items: ArrayList<History>) {
        pointsAdapter.setData(items)
        pointsAdapter.notifyItemInserted(0)
        binding.recyclerViewPoints.adapter = pointsAdapter

    }

    fun initPeriodBottomSheet() {
        val periodDialog = BottomSheetDialog(requireContext())
        periodDialog.setContentView(R.layout.dialog_period_bottomsheet)
        val thisWeek = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_this_week)
        val lastMonth = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_last_month)
        val last3Months = periodDialog.findViewById<LinearLayoutCompat>(R.id.btn_last_3_months)

        thisWeek?.setOnClickListener {
            Toast.makeText(requireContext(), requireContext().getString(R.string.this_week_toast_message), Toast.LENGTH_SHORT).show()
            filterThisWeek()
            periodDialog.dismiss()
        }
        lastMonth?.setOnClickListener {
            Toast.makeText(requireContext(), requireContext().getString(R.string.last_month_toast_message), Toast.LENGTH_SHORT).show()
            filterThisMonth()
            periodDialog.dismiss()
        }
        last3Months?.setOnClickListener {
            Toast.makeText(requireContext(), requireContext().getString(R.string.last_three_month_toast_message), Toast.LENGTH_SHORT).show()
            filterLast3Months()
            periodDialog.dismiss()
        }
        periodDialog.show()
    }

    fun initTypeBottomSheet() {
        val typeDialog = BottomSheetDialog(requireContext())
        typeDialog.setContentView(R.layout.dialog_type_bottomsheet)
        val all = typeDialog.findViewById<LinearLayoutCompat>(R.id.btn_all)
        val sent = typeDialog.findViewById<LinearLayoutCompat>(R.id.btn_sent)
        val received = typeDialog.findViewById<LinearLayoutCompat>(R.id.btn_received)

        all?.setOnClickListener {
            setNotificationsAdapter(pointsList)
            typeDialog.dismiss()
        }
        sent?.setOnClickListener {
            filterSentPoints()
            typeDialog.dismiss()
        }
        received?.setOnClickListener {
            filterReceivedPoints()
            typeDialog.dismiss()
        }
        typeDialog.show()
    }

    fun filterReceivedPoints() {
        sortedPointsList.clear()
        sortedPointsList = pointsList.filter {
            it.isReceveid == true
        }.toCollection(ArrayList())
        setNotificationsAdapter(sortedPointsList)

    }

    fun filterSentPoints() {
        sortedPointsList.clear()
        sortedPointsList = pointsList.filter {
            it.isReceveid == false
        }.toCollection(ArrayList())
        setNotificationsAdapter(sortedPointsList)
    }

    fun filterThisWeek() {
        sortedPointsList.clear()
        pointsList.forEach {
            if (DateUtility.hasBeenAweek(it.createdDate!!)){
                sortedPointsList.add(it)
            }
        }
        setNotificationsAdapter(sortedPointsList)
    }

    fun filterThisMonth() {
        sortedPointsList.clear()
        pointsList.forEach {
            if (DateUtility.hasBeenAmonth(it.createdDate!!)){
                sortedPointsList.add(it)
            }
        }
        setNotificationsAdapter(sortedPointsList)
    }

    fun filterLast3Months() {
        sortedPointsList.clear()
        pointsList.forEach {
            if (DateUtility.hasBeen3Months(it.createdDate!!)){
                sortedPointsList.add(it)
            }
        }
        setNotificationsAdapter(sortedPointsList)
    }


}
