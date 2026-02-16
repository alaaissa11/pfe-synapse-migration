package com.example.synapse.ui.presentation.fragments.settings

import android.app.AlertDialog
import android.app.Dialog
import android.content.Context
import android.graphics.Color
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.Window
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.navigation.fragment.findNavController
import com.example.synapse.R
import com.example.synapse.databinding.FragmentNotifSettingsBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.button.MaterialButton
import com.google.android.material.switchmaterial.SwitchMaterial
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.AndroidEntryPoint
import timber.log.Timber

@AndroidEntryPoint
class FragmentNotifSettings : BaseFragment<FragmentNotifSettingsBinding>(FragmentNotifSettingsBinding::inflate) {

    private val mViewModel: SettingsViewModel by activityViewModels()
    private lateinit var dialogNotifications: Dialog

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        context?.let { mViewModel.checkDate(it) }
        setViews()
        initDialogNotifications()
    }

    private fun setViews() {
        setPreviewSwitch()

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        binding.boutonBack.setOnClickListener {
            findNavController().popBackStack()
        }
    }

    private fun setPreviewSwitch() {
        val isNotificationActive = context?.let { mViewModel.getNotificationStatus(it) } ?: true
        val period = context?.let { mViewModel.getDeactivationPeriod(it) } ?: -1

        binding.activationSwitch.isChecked = isNotificationActive
        binding.activationSwitch.setOnCheckedChangeListener { _, checked ->
            if (checked) {
                binding.tvPeriodOff.text = requireContext().getString(R.string.on)
                val now = DateUtility.getStartMuteDate()
                handleNotificationStatus(true, now, now, -1)
            } else {
                dialogNotifications.show()
            }
        }

        if (isNotificationActive) {
            binding.tvPeriodOff.text = requireContext().getString(R.string.on)
        } else if (period > -1) {
            binding.tvPeriodOff.text = turnOffPeriod(requireContext(), period)
        }
    }

    private fun initDialogNotifications() {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView = LayoutInflater.from(context).inflate(R.layout.dialog_turn_off_notifications, null)
        dialogBuilder.setView(dialogView)
        dialogNotifications = dialogBuilder.create().apply {
            requestWindowFeature(Window.FEATURE_NO_TITLE)
            window?.setBackgroundDrawableResource(R.drawable.background_dialog)
            setCancelable(true)
        }

        val dismissButton = dialogView.findViewById<MaterialButton>(R.id.no)
        val saveButton = dialogView.findViewById<MaterialButton>(R.id.yes)

        val tvList = arrayListOf(
            dialogView.findViewById<MaterialTextView>(R.id.tv_1_hour),
            dialogView.findViewById<MaterialTextView>(R.id.tv_3_hours),
            dialogView.findViewById<MaterialTextView>(R.id.tv_24_hours),
            dialogView.findViewById<MaterialTextView>(R.id.tv_until_next)
        )

        val switchList = arrayListOf(
            dialogView.findViewById<SwitchMaterial>(R.id.sw_1_hour),
            dialogView.findViewById<SwitchMaterial>(R.id.sw_3_hours),
            dialogView.findViewById<SwitchMaterial>(R.id.sw_24_hours),
            dialogView.findViewById<SwitchMaterial>(R.id.sw_until_next)
        )

        switchList.forEachIndexed { index, switchMaterial ->
            switchMaterial.setOnCheckedChangeListener { _, checked ->
                if (checked) {
                    checkUncheckSwitch(switchList, tvList, index)
                } else {
                    tvList[index].setTextColor(Color.parseColor("#616161"))
                }
            }
        }

        dismissButton.setOnClickListener {
            dialogNotifications.dismiss()
        }

        saveButton.setOnClickListener {
            val pos = isCheckedPosition(switchList)
            if (pos > -1) {
                binding.tvPeriodOff.text = turnOffPeriod(requireContext(), pos)
                val startMute = DateUtility.getStartMuteDate()
                val endMute = DateUtility.getEndMuteDate(pos)

                Timber.tag("startMute").e("current formatted date $startMute")
                Timber.tag("endMute").e("end formatted date $endMute")

                handleNotificationStatus(false, startMute, endMute, pos)
            }
            dialogNotifications.dismiss()
        }
    }

    private fun handleNotificationStatus(
        isActive: Boolean,
        startMute: String,
        endMute: String,
        position: Int
    ) {
        mViewModel.updateNotificationStatus(
            startMute,
            endMute,
            onSuccess = {
                context?.let { cxt ->
                    mViewModel.saveNotificationStatus(cxt, isActive)
                    mViewModel.saveDeactivationPeriod(cxt, position)
                    mViewModel.saveEndMuteDate(cxt, DateUtility.getDateFromString(endMute))
                }
            },
            onError = {
                // Gérer l'erreur si besoin
            }
        )
    }

    private fun checkUncheckSwitch(
        switches: ArrayList<SwitchMaterial>,
        tvs: ArrayList<MaterialTextView>,
        position: Int
    ) {
        switches.forEachIndexed { index, switchMaterial ->
            switchMaterial.isChecked = index == position
            tvs[index].setTextColor(
                if (index == position) Color.parseColor("#000000")
                else Color.parseColor("#616161")
            )
        }
    }

    private fun isCheckedPosition(switches: ArrayList<SwitchMaterial>): Int {
        switches.forEachIndexed { index, switchMaterial ->
            if (switchMaterial.isChecked) return index
        }
        return -1
    }

    private fun turnOffPeriod(context: Context, position: Int): String {
        return when (position) {
            0 -> context.getString(R.string.off_one_hour)
            1 -> context.getString(R.string.off_three_hour)
            2 -> context.getString(R.string.off_one_day)
            3 -> context.getString(R.string.off_next_react)
            else -> ""
        }
    }
}
