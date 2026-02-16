package com.example.synapse.ui.presentation.fragments.history

import android.os.Bundle
import android.view.View
import androidx.activity.OnBackPressedCallback
import androidx.core.content.ContextCompat
import androidx.navigation.fragment.findNavController
import com.example.synapse.R
import com.example.synapse.databinding.FragmentHistoryBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.history.adapters.HistoryPagerAdapter
import com.example.synapse.ui.presentation.fragments.history.points.PointsFragment
import com.google.android.material.tabs.TabLayout
import com.google.android.material.tabs.TabLayoutMediator
import dagger.hilt.android.AndroidEntryPoint
import timber.log.Timber

@AndroidEntryPoint
class HistoryFragment : BaseFragment<FragmentHistoryBinding>(FragmentHistoryBinding::inflate) {

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        binding.boutonBack.setOnClickListener {
            findNavController().popBackStack()
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        setViews()
    }

    fun setViews() {
        val tabLayout = binding.tabLayout
        val pagerAdapter = HistoryPagerAdapter(requireActivity())
        binding.pager.adapter = pagerAdapter
        TabLayoutMediator(tabLayout, binding.pager) { tab, position ->
            when (position) {
                0 -> {
                    tab.text = requireContext().getString(R.string.points)
                    tab.icon =
                        ContextCompat.getDrawable(requireContext(), R.drawable.ic_outline_stars_24)
                }
                1 -> {
                    tab.text = requireContext().getString(R.string.gifts)
                    tab.icon =
                        ContextCompat.getDrawable(requireContext(), R.drawable.ic_secondary_gift)
                }
                else -> PointsFragment()
            }
        }.attach()
        tabLayout.addOnTabSelectedListener(object : TabLayout.OnTabSelectedListener {
            override fun onTabSelected(tab: TabLayout.Tab?) {
                binding.pager.currentItem = tab?.position!!
            }

                override fun onTabUnselected(tab: TabLayout.Tab?) {
                    //Unselected
                }

                override fun onTabReselected(tab: TabLayout.Tab?) {
                    //Reselected
                }

        })
    }
}
