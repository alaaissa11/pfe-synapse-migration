package com.example.synapse.ui.presentation.fragments.notifications

import android.content.Context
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
import com.example.domain.notifications.model.Notification
import com.example.synapse.R
import com.example.synapse.databinding.FragmentNotificationsBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.notifications.adapters.LargeNotificationsAdapter
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class NotificationsFragment :
    BaseFragment<FragmentNotificationsBinding>(FragmentNotificationsBinding::inflate) {


    private val viewModel: NotificationsViewModel by activityViewModels()

    @Inject
    lateinit var notificationadapter: LargeNotificationsAdapter
    private val notficationsList = ArrayList<Notification>()
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        notficationsList.clear()
        initDialogLoading()
        SynapseApplication.user?.userId?.let {
            viewModel.getNotificationFeed(it)
        }
        collectNotificationsFlow()
        binding.boutonBack.setOnClickListener {
            view.findNavController().popBackStack()
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

    }

    private fun collectNotificationsFlow() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.notificationfeed.collect { result ->
                    when (result) {
                        is BaseResult.Success -> {
                            Timber.tag("points").e(result.data.toString())
                            if (result.data.isNotEmpty()) {
                                notficationsList.clear()
                                result.data.forEach {
                                    context?.let { context ->
                                        setIconForNotification(
                                            context,
                                            it.type
                                        )
                                    }?.let { pair ->
                                        val icon = pair.first
                                        val title = pair.second
                                        notficationsList.add(
                                            Notification(
                                                it.date, it.description, it.id, it.seen, it.type,
                                                icon = icon, title = title
                                            )
                                        )
                                    }
                                }
                                setNotificationsAdapter(
                                    notficationsList.asReversed().toCollection(ArrayList())
                                )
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

    private fun setIconForNotification(context: Context, type: String?): Pair<Int, String> {
        var resIcon: Int = R.drawable.icon_arrow_image_yellow
        var title = context.getString(R.string.unknown)
        when (type) {
            ("G") -> {
                resIcon = R.drawable.icon_arrow_image_yellow
                title = context.getString(R.string.challenge)
            }
            ("R") -> {
                resIcon = R.drawable.ic_add_recognition
                title = context.getString(R.string.recognition)

            }
            ("CG") -> {
                resIcon = R.drawable.ic_blue_comment
                title = context.getString(R.string.comment)

            }
            ("CO") -> {
                resIcon = R.drawable.icon_arrow_image_yellow
                title = context.getString(R.string.challenge)
            }
            ("GA") -> {
                resIcon = R.drawable.ic_blue_gift
                title = context.getString(R.string.gift)

            }
            ("GR") -> {
                resIcon = R.drawable.ic_blue_gift
                title = context.getString(R.string.gift)

            }
            ("L") -> {
                resIcon = R.drawable.ic_red_heart
                title = context.getString(R.string.like)

            }
            ("C") -> {
                resIcon = R.drawable.ic_blue_comment
                title = context.getString(R.string.comment)
            }
            ("T") -> {
                resIcon = R.drawable.icon_arrow_image_yellow
                title = context.getString(R.string.challenge)


            }

        }
        return Pair(resIcon, title)

    }


    private fun setNotificationsAdapter(items: ArrayList<Notification>) {
        notificationadapter.setData(items)
        notificationadapter.notifyItemInserted(0)
        binding.recyclerViewNotifications.adapter = notificationadapter
        binding.recyclerViewNotifications.addItemDecoration(MarginItemDecoration(0))

    }
}
