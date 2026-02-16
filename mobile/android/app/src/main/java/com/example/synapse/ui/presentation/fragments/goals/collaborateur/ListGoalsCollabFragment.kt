package com.example.synapse.ui.presentation.fragments.goals.collaborateur

import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.synapse.R
import com.example.synapse.databinding.FragmentListGoalsForCollabBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.goals.common.FilterButtonAdapter
import com.example.synapse.ui.presentation.fragments.goals.common.FilterButtonItem
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.MyGoalsFilterButtonListener
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.ObjectivesListener
import com.example.synapse.ui.presentation.fragments.home.adapters.ObjectivesAdapter
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import javax.inject.Inject

@AndroidEntryPoint
class ListGoalsCollabFragment :
    BaseFragment<FragmentListGoalsForCollabBinding>(FragmentListGoalsForCollabBinding::inflate),
    MyGoalsFilterButtonListener, ObjectivesListener {

    private val viewModel: ListGoalsCollabViewModel by activityViewModels()

    @Inject
    lateinit var objectivesAdapter: ObjectivesAdapter

    @Inject
    lateinit var filterbuttonAdapter: FilterButtonAdapter
    private var objectivesList = ArrayList<Objective>()
    private val filterlist = ArrayList<FilterButtonItem>()
    private var filteredobjectivesList = ArrayList<Objective>()
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setBackbutton()
        initDialogLoading()
        objectivesList.clear()
        collectOwnObjectiveManagerFlow()
        SynapseApplication.user?.userId?.let {
            viewModel.geObjectives(it)
        }

        seObjectivesAdapter(objectivesList)
        filterlist.clear()
        filterlist.add(FilterButtonItem(false, requireContext().getString(R.string.all)))
        filterlist.add(FilterButtonItem(false, requireContext().getString(R.string.in_progress)))
        filterlist.add(FilterButtonItem(false, requireContext().getString(R.string.done)))
        setFilterRecycler(filterlist)
        filteredobjectivesList.clear()
    }

    private fun collectOwnObjectiveManagerFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.objectives.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            objectivesList = result.data
                            filteredobjectivesList = objectivesList
                            seObjectivesAdapter(objectivesList)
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

    private fun setBackbutton() {
        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
    }

    private fun setFilterRecycler(items: ArrayList<FilterButtonItem>) {
        filterbuttonAdapter.setData(items)
        filterbuttonAdapter.setOnClickListener(this)
        binding.recyclerViewFilters.apply {
            adapter = filterbuttonAdapter
        }
    }

    private fun seObjectivesAdapter(items: ArrayList<Objective>) {

        objectivesAdapter.setOnClickListener(this)
        objectivesAdapter.setData(items.toList())
        objectivesAdapter.notifyItemInserted(0)
        binding.recyclerViewObjectives.apply {
            adapter = objectivesAdapter
        }
    }


    private fun filterListInProgress(items: ArrayList<Objective>) {
        filteredobjectivesList = items.filter {
            it.isClosed == false
        }.toCollection(ArrayList())
        seObjectivesAdapter(filteredobjectivesList)
    }

    private fun filterListDone(items: ArrayList<Objective>) {
        filteredobjectivesList = items.filter {
            it.isClosed == true
        }.toCollection(ArrayList())
        seObjectivesAdapter(filteredobjectivesList)
    }

    override fun clickonFilter(position: Int) {
        when (position) {
            (0) -> {
                filteredobjectivesList = objectivesList
                seObjectivesAdapter(objectivesList)
            }
            (1) -> {
                filterListInProgress(objectivesList)
            }
            (2) -> {
                filterListDone(objectivesList)
            }
        }

    }

    override fun clickonObjective(position: Int) {
        try {
            val item = filteredobjectivesList[position]
            val action =
                ListGoalsCollabFragmentDirections.actionListGoalsCollabFragment2ToDetailsGoalsCollabFragment(
                    item
                )
            view?.findNavController()?.navigate(action)
        } catch (exception: IndexOutOfBoundsException) {
            showSnackbar(R.string.there_seems_to_be_a_problem)
        }

    }


}
