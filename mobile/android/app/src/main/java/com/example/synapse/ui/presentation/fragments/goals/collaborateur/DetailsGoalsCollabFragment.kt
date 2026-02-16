package com.example.synapse.ui.presentation.fragments.goals.collaborateur

import android.os.Bundle
import android.view.View
import android.view.View.GONE
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.bumptech.glide.Glide
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.domain.tasks.model.dto.UpdateRequestItem
import com.example.domain.tasks.model.dto.UpdateTaskRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentDetailsGoalsCollaborateurBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters.TasksAdapter
import com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters.TasksItem
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.TasksItemListener
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class DetailsGoalsCollabFragment :
    BaseFragment<FragmentDetailsGoalsCollaborateurBinding>(FragmentDetailsGoalsCollaborateurBinding::inflate),
    TasksItemListener {

    private val viewModel: DetailsGoalsCollabViewModel by activityViewModels()

    @Inject
    lateinit var tasksAdapter: TasksAdapter
    private var tasksList = ArrayList<TasksItem>()
    private var selectedtasksList = ArrayList<TasksItem>()

    lateinit var objective: Objective

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        tasksList.clear()
        setViews()
        initDialogLoading()
    }

    private fun getArgument(): Objective {
        lateinit var objectif: Objective
        arguments?.let {
            objectif = DetailsGoalsCollabFragmentArgs.fromBundle(it).objectif
        }
        return objectif
    }

    fun setVisibilityForButton(objectif: Objective) {
        var allTasksDone = true
        objectif.tasks?.forEach {
            if (it.done != true) {
                allTasksDone = false
            }
        }
        Timber.tag("allTasksDone").e(allTasksDone.toString())
        if ((objectif.isClosed!!) || (allTasksDone)) {
            binding.boutonSubmit.visibility = View.GONE
            binding.recyclerViewTasks.isClickable = false
        }
    }

    fun setViews() {
        objective = getArgument()
        Timber.tag("DetailsGoalsCollab").e(objective.toString())
        val manager = "${objective.userSender?.prenom} ${objective.userSender?.nom}"
        binding.textViewSkill.text = objective.libelle
        binding.textViewDate.text = objective.deadLine
        binding.textViewManager.text = manager
        binding.textViewDescription.text = objective.description
        binding.textViewNote.text = objective.note
        binding.textViewPoints.text = objective.points
        binding.textViewComment.text = objective.comment
        binding.textView2.text = objective.nom

        if (objective.badge.isNullOrEmpty()) {
            binding.imageViewProfilwxc.visibility = GONE
            binding.manager592.visibility = GONE
        } else {
            Glide.with(requireContext())
                .load(objective.badge)
                .into(binding.imageViewProfilwxc)
        }

        objective.tasks?.forEach {
            tasksList.add(TasksItem(false, it.description, it.done, it.id, it.points))
        }
        setTasksAdapter(tasksList)
        //setVisibilityForButton(objective)
        binding.boutonSubmit.setOnClickListener {
            if (objective.isClosed == false) {
                if (selectedtasksList.isNotEmpty()) {
                    collectUpdateTaskFlow()
                    var listOfTaskstoUpdate = fillUpdateRequetList(selectedtasksList, objective.id)
                    viewModel.updateStatutTask(
                        UpdateTaskRequest(
                            listOfTaskstoUpdate
                        )
                    )
                } else {
                    showSnackbar(R.string.please_select_a_task_to_terminate)
                }
            } else {
                binding.recyclerViewTasks.isClickable = false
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

    private fun collectUpdateTaskFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.updateStatutTask.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            if (result.data) {
                                showSnackbar(R.string.tasks_upsated_succesfuly)
                                findNavController().navigate(R.id.homeFragment)

                            } else {
                                showSnackbar(R.string.tasks_upsated_succesfuly)
                            }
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
                        // Adding an "else" to make the `when` exhaustive
                        else -> {
                            // Handle any unexpected or new result types
                            dialogLoading.dismiss()
                        }
                    }
                }
            }
        }
    }

    private fun setTasksAdapter(items: ArrayList<TasksItem>) {
        tasksAdapter.setData(items, objective.isClosed ?: false)
        tasksAdapter.setOnClickListener(this)
        tasksAdapter.notifyItemInserted(0)
        binding.recyclerViewTasks.apply {
            adapter = tasksAdapter
        }
    }

    override fun clickonTask(position: Int) {
        var selectedTask = tasksList[position]
        addSelectedItemToList(selectedTask, position)
    }

    fun addSelectedItemToList(selectedpeer: TasksItem, position: Int) {
        if (selectedtasksList.contains(selectedpeer)) {
            selectedtasksList.remove(selectedpeer)
        } else {
            selectedtasksList.add(tasksList[position])
        }
    }

    private fun fillUpdateRequetList(
        selectedTasksList: List<TasksItem>,
        idObjectif: String
    ): ArrayList<UpdateRequestItem> {
        var updateTaskList: ArrayList<UpdateRequestItem> = ArrayList()
        selectedTasksList.forEach {
            updateTaskList.add(
                UpdateRequestItem(
                    idTask = it.id, idObjectif = idObjectif, statut = it.isSelected
                )
            )

        }
        return updateTaskList
    }
}
