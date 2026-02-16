package com.example.synapse.ui.presentation.fragments.goals.manager

import android.app.AlertDialog
import android.app.Dialog
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.View.GONE
import android.view.View.VISIBLE
import android.view.Window
import android.widget.Button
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
import com.example.domain.objectives.model.dto.UpdateStatutObjectifRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentDetailsGoalsManagerBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters.TasksItem
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.ManagerTasksAdapter
import com.google.android.material.switchmaterial.SwitchMaterial
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class DetailsGoalsManagerFragment :
    BaseFragment<FragmentDetailsGoalsManagerBinding>(FragmentDetailsGoalsManagerBinding::inflate) {
    @Inject
    lateinit var tasksAdapter: ManagerTasksAdapter
    private val tasksList = ArrayList<TasksItem>()
    lateinit var dialogEndGoal: Dialog


    private val viewModel: DetailsGoalManagerViewModel by activityViewModels()


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        tasksList.clear()
        initDialogLoading()
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
        setViews()
    }

    private fun getArgument(): Objective {
        lateinit var objectif: Objective
        arguments?.let {
            objectif = DetailsGoalsManagerFragmentArgs.fromBundle(it).objectif
        }
        return objectif
    }

    private fun setTasksAdapter(items: ArrayList<TasksItem>) {

        tasksAdapter.setData(items)
        tasksAdapter.notifyItemInserted(0)
        binding.recyclerViewTasks.apply {
            adapter = tasksAdapter
        }
    }

    fun setVisibilityForButtons(objectif: Objective) {
        var allTasksDone = true
        objectif.tasks?.forEach {
            if (it.done != true) {
                allTasksDone = false
            }
        }
        Timber.tag("allTasksDone").e(allTasksDone.toString())
        if ((objectif.isClosed != true)) {
            binding.yes.visibility = VISIBLE
        }
    }

    private fun collectUpdateObjectifFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.updateStatutObjectif.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            if (result.data) {

                                dialogLoading.dismiss()
                                view?.findNavController()
                                    ?.navigate(R.id.listofGoalsForManager)
                                showSnackbar(R.string.goal_closed)
                            } else {
                                findNavController().navigate(R.id.homeFragment)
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
                    }
                }
            }
        }

    }

    fun setViews() {
        val objective = getArgument()
        Timber.tag("DetailsGoalsManager").e(objective.toString())
        val collaborator = "${objective.userRec?.prenom} ${objective.userRec?.nom}"
        binding.textView12.text = objective.libelle
        binding.textViewDate.text = objective.deadLine
        binding.textViewNote.text = objective.note
        binding.textViewComment.text = objective.comment
        binding.descriptionValue.text = objective.description
        binding.collabValue.text = collaborator
        binding.points.text = objective.points
        binding.textView2.text = objective.nom

        if (objective.badge.isNullOrEmpty()){
            binding.imageViewProfilwxc.visibility = GONE
            binding.manager592.visibility = GONE
        }else{
            Glide.with(requireContext())
                .load(objective.badge)
                .into(binding.imageViewProfilwxc)
        }

        objective.tasks?.forEach {
            tasksList.add(TasksItem(false, it.description, it.done, it.id, it.points))
        }
        setTasksAdapter(tasksList)

        setVisibilityForButtons(objective)
        binding.yes.setOnClickListener {
            if (objective.isClosed == false){
                initDialogEndGoal(objective)
                dialogEndGoal.show()
            }

        }
        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }
    }

    fun initDialogEndGoal(objecitf: Objective) {
        var recompenseGiven = false
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_confirm_end_objectiv, null)
        dialogBuilder.setView(dialogView)
        dialogEndGoal = dialogBuilder.create()
        dialogEndGoal.requestWindowFeature(Window.FEATURE_NO_TITLE)
        dialogEndGoal.window!!.setBackgroundDrawableResource(R.drawable.background_dialog)
        val confirmButton = dialogView.findViewById<Button>(R.id.yes)
        val dismissButton = dialogView.findViewById<Button>(R.id.no)
        val switch = dialogView.findViewById<SwitchMaterial>(R.id.switchBadge)
        val yesNoTextView = dialogView.findViewById<MaterialTextView>(R.id.yes_no_textview)

        switch.setOnCheckedChangeListener { _, isChecked ->
            recompenseGiven = isChecked
            if (isChecked) {
                yesNoTextView.text = requireContext().getString(R.string.yes)
            } else {
                yesNoTextView.text = requireContext().getString(R.string.no)
            }
        }
        confirmButton.setOnClickListener {
            collectUpdateObjectifFlow()
            Timber.tag("updateStatutObjectif").e(SynapseApplication.idObjectif)
            viewModel.updateStatutObjectif(
                UpdateStatutObjectifRequest(
                    SynapseApplication.idObjectif, true, recompenseGiven
                )
            )
            dialogEndGoal.dismiss()

        }
        dismissButton.setOnClickListener {
            dialogEndGoal.dismiss()
        }
    }


}
