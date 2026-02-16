package com.example.synapse.ui.presentation.fragments.goals.manager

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
import com.example.synapse.databinding.FragmentListgoalsForManagerBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.goals.common.FilterButtonAdapter
import com.example.synapse.ui.presentation.fragments.goals.common.FilterButtonItem
import com.example.synapse.ui.presentation.fragments.goals.common.FilterMyTeamGoalsButtonAdapter
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.MyGoalsFilterButtonListener
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.MyTeamGoalsFilterButtonListener
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.ObjectivesEmployeesForManagerListener
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.ObjectivesListener
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.EmployeesAdapter
import com.example.synapse.ui.presentation.fragments.home.adapters.ObjectivesAdapter
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class ListofGoalsForManagerFragment :
    BaseFragment<FragmentListgoalsForManagerBinding>(FragmentListgoalsForManagerBinding::inflate),
    MyGoalsFilterButtonListener, ObjectivesListener, MyTeamGoalsFilterButtonListener,
    ObjectivesEmployeesForManagerListener {

    private val viewModel: ListGoalsManagerViewModel by activityViewModels()

    @Inject
    lateinit var employeeAdapter: EmployeesAdapter

    @Inject
    lateinit var objectivesAdapter: ObjectivesAdapter

    @Inject
    lateinit var filterMyTeambuttonAdapter: FilterMyTeamGoalsButtonAdapter
    private var epmloyeesList = ArrayList<Objective>()
    private var filteredepmloyeesList = ArrayList<Objective>()

    @Inject
    lateinit var filterbuttonAdapter: FilterButtonAdapter
    private var objectivesList = ArrayList<Objective>()
    private val filterlist = ArrayList<FilterButtonItem>()
    private var filteredobjectivesList = ArrayList<Objective>()


    override fun onDestroy() {
        super.onDestroy()
        SynapseApplication.clickedonEmployeeObjectives.value.id = ""
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setBackbutton()
        binding.addObjectif.setOnClickListener {
            view.findNavController().navigate(R.id.setAGoalCollaboratorSelector)
        }
        initDialogLoading()
        SynapseApplication.user?.userId?.let {
            viewModel.getObjectivesForManager(it)
            viewModel.getOwnObjectivesForManager(it)
        }
        epmloyeesList.clear()
        collectObjectiveManagerFlow()
        collectclickFromEmployeesManagers()
        objectivesList.clear()
        collectOwnObjectiveManagerFlow()
        filterlist.clear()
        filterlist.add(FilterButtonItem(false, requireContext().getString(R.string.all)))
        filterlist.add(FilterButtonItem(false, requireContext().getString(R.string.in_progress)))
        filterlist.add(FilterButtonItem(false, requireContext().getString(R.string.done)))
        setFilterRecycler(filterlist)
        setFilterMyTeamGoalsRecycler(filterlist)
        filteredobjectivesList.clear()
    }

    private fun setBackbutton() {
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
        binding.boutonBack.setOnClickListener {
            SynapseApplication.clickedonEmployeeObjectives.value.id = ""
            view?.findNavController()?.popBackStack()
        }
    }

    private fun collectclickFromEmployeesManagers() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                SynapseApplication.clickedonEmployeeObjectives.collect { result ->
                    if (!(result.id.isNullOrEmpty())) {
                        SynapseApplication.clickedonEmployeeObjectives.value.id = ""
                        val action =
                            ListofGoalsForManagerFragmentDirections.actionListofGoalsForManagerToDetailsGoalsManagerFragment(
                                result
                            )
                        findNavController().navigate(action)
                    }
                }
            }
        }


    }

    private fun collectObjectiveManagerFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.objectiveManager.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            epmloyeesList = result.data
                            setEmployeesAdapter(epmloyeesList)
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

    private fun collectOwnObjectiveManagerFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.ownobjectiveManager.collect { result ->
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


    private fun setFilterForEmployeesRecycler(items: ArrayList<FilterButtonItem>) {
        filterbuttonAdapter.setData(items)
        filterbuttonAdapter.setOnClickListener(this)
        binding.recyclerViewFiltersForEmployees.apply {
            adapter = filterbuttonAdapter
        }
    }

    private fun setFilterRecycler(items: ArrayList<FilterButtonItem>) {
        filterbuttonAdapter.setData(items)
        filterbuttonAdapter.setOnClickListener(this)
        binding.recyclerViewFilters.apply {
            adapter = filterbuttonAdapter
        }
    }

    private fun setFilterMyTeamGoalsRecycler(items: ArrayList<FilterButtonItem>) {
        filterMyTeambuttonAdapter.setData(items)
        filterMyTeambuttonAdapter.setOnClickListener(this)
        binding.recyclerViewFiltersForEmployees.apply {
            adapter = filterMyTeambuttonAdapter
        }
    }

    private fun setEmployeesAdapter(items: ArrayList<Objective>) {

        employeeAdapter.setData(items)
        employeeAdapter.notifyItemInserted(0)
        binding.recyclerViewEmployees.apply {
            adapter = employeeAdapter
        }
    }

    private fun seObjectivesAdapter(items: ArrayList<Objective>) {

        objectivesAdapter.setOnClickListener(this)
        objectivesAdapter.setData(items)
        objectivesAdapter.notifyItemInserted(0)
        binding.recyclerViewObjectives.apply {
            adapter = objectivesAdapter
        }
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

    private fun filterMyTeamGoalsListInProgress(items: ArrayList<Objective>) {
        filteredepmloyeesList = items.filter {
            it.isClosed == false
        }.toCollection(ArrayList())
        setEmployeesAdapter(filteredepmloyeesList)
    }

    private fun filterMyTeamGoalsListDone(items: ArrayList<Objective>) {
        filteredepmloyeesList = items.filter {
            it.isClosed == true
        }.toCollection(ArrayList())
        setEmployeesAdapter(filteredepmloyeesList)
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


    override fun clickonObjective(position: Int) {
        Timber.tag("manager").e(position.toString())
        val action =
            ListofGoalsForManagerFragmentDirections.actionListofGoalsForManagerToDetailsGoalsCollabFragment(
                filteredobjectivesList[position]
            )
        findNavController().navigate(action)
    }

    override fun clickonTeamGoalsFilter(position: Int) {
        when (position) {
            (0) -> {
                filteredepmloyeesList = epmloyeesList
                setEmployeesAdapter(filteredepmloyeesList)
            }
            (1) -> {
                filterMyTeamGoalsListInProgress(epmloyeesList)
            }
            (2) -> {
                filterMyTeamGoalsListDone(epmloyeesList)
            }
        }
    }

    override fun clickonObjectiveEmployeeForManager(position: Int) {

    }
}
