package com.example.synapse.ui.presentation.fragments.goals.manager

import android.os.Bundle
import android.os.Parcel
import android.view.View
import android.view.View.GONE
import android.view.View.VISIBLE
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.dto.AddObjectifRequest
import com.example.domain.skills.model.dto.Task
import com.example.synapse.R
import com.example.synapse.databinding.FragmentSetAGoalBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters.TasksItem
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.TasksItemListener
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.SkillsAdapter
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.TasksForSeatAGoalAdapter
import com.example.synapse.ui.presentation.fragments.goals.manager.adapters.model.Skill
import com.example.synapse.ui.presentation.fragments.recognition.Peer
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionTypesItemListener
import com.example.synapse.ui.presentation.utils.DateUtility.getDateFromDatePicker
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import com.google.android.material.datepicker.CalendarConstraints
import com.google.android.material.datepicker.MaterialDatePicker
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import java.util.*
import javax.inject.Inject

@AndroidEntryPoint
class SetAGoalFragment :
    BaseFragment<FragmentSetAGoalBinding>(FragmentSetAGoalBinding::inflate),
    RecognitionTypesItemListener, TasksItemListener {
    private val viewModel: SetAGoalViewModel by activityViewModels()

    private var mSelectedPeer : Peer? = null
    private var totalPoints: Int = 0

    var badge: Boolean = false


    @Inject
    lateinit var skillsadapter: SkillsAdapter
    private val skillsList = ArrayList<Skill>()
    var selectedSkill: Skill? = null

    @Inject
    lateinit var tasksAdapter: TasksForSeatAGoalAdapter
    private val tasksList = ArrayList<TasksItem>()
    private var selectedtasksList = ArrayList<TasksItem>()


    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        //recentlyRecognitionList.clear()
        initDialogLoading()

        mSelectedPeer = arguments?.getParcelable("selected_collaborator")

        viewModel.getRecognitionTypes()
        collectFlows()
        setNavigation()
        setViews()
    }

    private fun collectFlows() {
        collectListofRecognitionTypes()
        collectaddObjectifFlow()
    }

    private fun setMaterialDatePicker() {
        binding.textinputDate.setOnClickListener {
            Locale.setDefault(Locale.UK)
            val today = MaterialDatePicker.todayInUtcMilliseconds()
            val constraintsBuilder =
                CalendarConstraints.Builder()
                    .setValidator(object : CalendarConstraints.DateValidator {
                        override fun isValid(date: Long): Boolean {
                            return date > today
                        }
                        override fun writeToParcel(p0: Parcel?, p1: Int) {}

                        override fun describeContents(): Int {
                            return 0
                        }
                    }).build()
            val datePicker =
                MaterialDatePicker.Builder.datePicker()
                    .setTheme(R.style.CustomThemeOverlay_MaterialCalendar_Fullscreen)
                    .setTitleText(getString(R.string.select_a_date))
                    .setNegativeButtonText(R.string.cancel)
                    .setPositiveButtonText(R.string.ok)
                    .setCalendarConstraints(constraintsBuilder)
                    .build()
            datePicker.addOnPositiveButtonClickListener {
                val date = getDateForTextfield(it)
                binding.textinputDate.setText(
                    date
                )
            }
            datePicker.show(childFragmentManager, "tag")
        }
    }

    private fun setSubmitButton() {
        binding.boutonSubmit.setOnClickListener {

            if(mSelectedPeer == null){
                showSnackbar(R.string.goal_messing_collaborator)
            }else if(binding.textinputNom.text.toString().isEmpty()){
                showSnackbar(R.string.goal_messing_name)
            }else if(selectedSkill?.titre.isNullOrEmpty()){
                showSnackbar(R.string.goal_messing_skill)
            }else if(selectedtasksList.isEmpty()){
                showSnackbar(R.string.goal_messing_task)
            }else if( binding.textinputPoints.text.toString().isEmpty()){
                showSnackbar(R.string.goal_messing_point)
            }else if(binding.textinputDate.text.toString().isEmpty()){
                showSnackbar(R.string.goal_messing_due_date)
            }else if ( SynapseApplication.user?.userId?.isEmpty() == true) {
                showSnackbar(R.string.some_fields_are_empty)
            } else {

                binding.boutonSubmit.isEnabled = false
                val nom = binding.textinputNom.text.toString()
                val points = binding.textinputPoints.text.toString()
                val deadline = binding.textinputDate.text.toString()
                val userSenderid = SynapseApplication.user?.userId
                val note = binding.textinputComment.text.toString()
                val taskId = selectedtasksList.filter {
                    it.id?.isNotEmpty() == true
                }.map {
                    it.id!!
                }
                val userid = mSelectedPeer?.userId
                Timber.tag("userid").e(userid)
                val addObjectifRequest = AddObjectifRequest(
                    nom = nom,
                    points = points,
                    isClosed = false,
                    deadLine = deadline,
                    userId = userid,
                    badge = badge,
                    note = note,
                    taskIds = taskId,
                    userSenderId = userSenderid,
                    comment = "comment"
                )
                viewModel.addObjectif(addObjectifRequest)

            }

        }

    }

    private fun setViews() {
        setMaterialDatePicker()
        setSubmitButton()
        setBadgeSwitch()

    }

    private fun setBadgeSwitch() {
        binding.switchisInvisible.setOnCheckedChangeListener { _, isChecked ->
            badge = isChecked
        }
    }

    private fun getDateForTextfield(dateMillies: Long): String {
        val calendar = Calendar.getInstance(TimeZone.getTimeZone("UTC"))
        calendar.time = Date(dateMillies)
        val date = getDateFromDatePicker(
            calendar.get(Calendar.DAY_OF_MONTH),
            calendar.get(Calendar.MONTH),
            calendar.get(Calendar.YEAR)
        )
        return date
    }

    fun setNavigation() {
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })
        binding.boutonBack.setOnClickListener {
            view?.findNavController()?.popBackStack()
        }
    }

    private fun collectListofRecognitionTypes() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.skillypes.collect { it ->
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            Timber.tag("it.data").e(it.data.toString())
                            val listofRecognitionsRemote = it.data
                            listofRecognitionsRemote.forEach { skill ->
                                skillsList.add(
                                    Skill(
                                        id = skill.id,
                                        description = skill.description,
                                        tasks = skill.tasks,
                                        icon = skill.icon,
                                        isSelected = false,
                                        resId = 0,
                                        titre = skill.titre,
                                        iconPath = skill.iconPath
                                    )
                                )
                            }
                            setRecognitionTypesAdapter(skillsList)
                            dialogLoading.dismiss()

                        }
                        is BaseResult.Loading -> {
                            Timber.tag("Loading").e("Loading")

                            dialogLoading.show()
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("ErrorUnknown").e("ErrorUnknown")

                            showSnackbar(R.string.check_internet_or_entries)
                            dialogLoading.dismiss()
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("ErrorWrongEntry").e("ErrorWrongEntry")

                            showSnackbar(R.string.check_internet_or_entries)
                            dialogLoading.dismiss()
                        }
                        BaseResult.Init -> {
                            Timber.tag("Init").e("Init")

                            Timber.tag("init").e("init")
                        }
                        BaseResult.NoContent -> {
                            Timber.tag("NoContent").e("NoContent")

                            showSnackbar(R.string.check_entries)
                            dialogLoading.dismiss()

                        }
                    }
                }
            }
        }

    }

    private fun collectaddObjectifFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.addObjectif.collect { it ->
                    binding.boutonSubmit.isEnabled = true
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            Timber.tag("success").e("success")
                            showSnackbar(R.string.goal_add_success)
                            viewModel._addObjectif.value = BaseResult.NoContent
                            view?.findNavController()?.navigate(R.id.homeFragment)

                            dialogLoading.dismiss()

                        }
                        is BaseResult.Loading -> {
                            Timber.tag("Loading").e("Loading")

                            dialogLoading.show()
                        }
                        is BaseResult.ErrorUnknown -> {
                            Timber.tag("ErrorUnknown").e("ErrorUnknown")

                            showSnackbar(R.string.check_internet_or_entries)
                            dialogLoading.dismiss()
                        }
                        is BaseResult.ErrorWrongEntry -> {
                            Timber.tag("ErrorWrongEntry").e("ErrorWrongEntry")

                            showSnackbar(R.string.check_internet_or_entries)
                            dialogLoading.dismiss()
                        }
                        BaseResult.Init -> {
                            Timber.tag("Init").e("Init")
                        }
                        BaseResult.NoContent -> {
                            Timber.tag("NoContent").e("NoContent")

                            //  showSnackbar(R.string.check_entries)
                            //  dialogLoading.dismiss()

                        }
                    }
                }
            }
        }

    }

    private fun setRecognitionTypesAdapter(items: ArrayList<Skill>) {

        skillsadapter.setData(items)
        skillsadapter.setOnClickListener(this)
        skillsadapter.notifyItemInserted(0)
        binding.recyclerViewTypes.apply {
            adapter = skillsadapter
            addItemDecoration(MarginItemDecoration(1))
        }
    }

    private fun setTasksAdapter(items: ArrayList<TasksItem>) {

        tasksAdapter.setData(items)
        tasksAdapter.setOnClickListener(this)
        tasksAdapter.notifyItemInserted(0)
        binding.recyclerViewTasks.apply {
            adapter = tasksAdapter
        }
    }


    private fun setDescriptionText(text: String?) {
        text?.let {
            binding.descriptionEditText.setText(it)
        }
    }

    fun addSelectedTaskToList(selectedpeer: TasksItem, position: Int) {
        if (selectedtasksList.contains(selectedpeer)) {
            if (selectedpeer.points?.isNotEmpty() == true) {
                decrementtNbrOfPoints(selectedpeer.points)
                setNbrPointsTextField(totalPoints.toString())
            }
            selectedtasksList.remove(selectedpeer)
        } else {
            if (selectedpeer.points?.isNotEmpty() == true) {
                incrementNbrOfPoints(selectedpeer.points)
                setNbrPointsTextField(totalPoints.toString())
            }
            selectedtasksList.add(tasksList[position])
        }
    }

    fun fillTasksList(list: List<Task>?) {
        tasksList.clear()
        list?.forEach {
            Timber.tag("it").e(it.toString())
            tasksList.add(
                TasksItem(
                    false,
                    description = it.description,
                    id = it.id,
                    points = it.points,
                    done = it.done,
                )
            )
        }


    }

    override fun clickonRecognitionType(position: Int) {
        totalPoints = 0
        selectedSkill = skillsList[position]
        setDescriptionText(selectedSkill?.description)
        binding.badgePreview.text = selectedSkill?.titre
        if (selectedSkill?.tasks?.isNotEmpty() == true) {
            binding.recyclerViewTasks.visibility = VISIBLE
            binding.manager28998.visibility = VISIBLE
            fillTasksList(selectedSkill?.tasks)
            setTasksAdapter(tasksList)
        } else {
            binding.recyclerViewTasks.visibility = GONE
            binding.manager28998.visibility = GONE

        }


    }

    private fun setNbrPointsTextField(points: String) {
        Timber.tag("POINTS").e(points)
        binding.textinputPoints.setText(points)
    }

    private fun incrementNbrOfPoints(points: String?) {
        try {
            Timber.tag("3").e("3")

            val NbrPoints = points?.toInt()
            NbrPoints?.let {
                Timber.tag("4").e("4")
                totalPoints += NbrPoints
            }
        } catch (exception: NumberFormatException) {
            showSnackbar(R.string.error_while_adding_number_of_points)
        }
    }

    private fun decrementtNbrOfPoints(points: String?) {
        try {
            val NbrPoints = points?.toInt()
            NbrPoints?.let {
                totalPoints -= NbrPoints
            }
        } catch (exception: NumberFormatException) {
            showSnackbar(R.string.error_while_adding_number_of_points)
        }
    }

    override fun clickonTask(position: Int) {
        val selectedTask = tasksList[position]
        addSelectedTaskToList(selectedTask, position)

    }
}

