package com.example.synapse.ui.presentation.fragments.history.adapters

import androidx.fragment.app.Fragment
import androidx.fragment.app.FragmentActivity
import androidx.viewpager2.adapter.FragmentStateAdapter
import com.example.synapse.ui.presentation.fragments.history.gifts.GiftsFragment
import com.example.synapse.ui.presentation.fragments.history.points.PointsFragment

class HistoryPagerAdapter(fa: FragmentActivity) : FragmentStateAdapter(fa) {
    override fun getItemCount(): Int {
        return 2
    }

    override fun createFragment(position: Int): Fragment = when (position) {
        0 -> PointsFragment()
        1 -> GiftsFragment()
        else -> PointsFragment()
    }
}
