package com.example.synapse.ui.presentation.fragments.home

import android.os.Bundle
import android.view.View
import androidx.navigation.NavDestination
import androidx.navigation.fragment.NavHostFragment
import androidx.navigation.ui.setupWithNavController
import com.example.synapse.R
import com.example.synapse.databinding.FragmentHomeHostBinding
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.google.android.material.bottomnavigation.BottomNavigationView
import dagger.hilt.android.AndroidEntryPoint

@AndroidEntryPoint
class HomeHostFragment :
    BaseFragment<FragmentHomeHostBinding>(FragmentHomeHostBinding::inflate) {

    lateinit var navView: BottomNavigationView

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        navView = binding.navView
        val navHostFragment =
            childFragmentManager.findFragmentById(R.id.home_host_fragment) as NavHostFragment
        val navController = navHostFragment.navController
        navView.setupWithNavController(navController)

        navController.addOnDestinationChangedListener { _, nd: NavDestination, _ ->
            if (nd.id == R.id.profilFragment
                || nd.id == R.id.recognitionStepOneFragment || nd.id == R.id.recognitionStepTwoFragment || nd.id == R.id.recognitionPreviewFragment || nd.id == R.id.notificationsFragment
                || nd.id == R.id.verificationCodeFragment || nd.id == R.id.newPasswordFragment || nd.id == R.id.editProfilFragment2 || nd.id == R.id.listGoalsCollabFragment2
                || nd.id == R.id.detailsGoalsCollabFragment || nd.id == R.id.listofGoalsForManager || nd.id == R.id.detailsGoalsManagerFragment
                || nd.id == R.id.leaderBoardTopAppreciatedFragment2 || nd.id == R.id.leaderBoardTopGenerousFragment
                || nd.id == R.id.giftShopFragment || nd.id == R.id.fragmentChooseTenant2 || nd.id == R.id.setAGoalCollaboratorSelector
                || nd.id == R.id.detailsGoalsCollabFragment || nd.id == R.id.listofGoalsForManager || nd.id == R.id.detailsGoalsManagerFragment || nd.id == R.id.historyFragment
                || nd.id == R.id.setAGoalFragment || nd.id == R.id.recognitionFragmentHome || nd.id == R.id.fragmentNotifSettings
            ) {
                navView.visibility = View.GONE
            } else {
                navView.visibility = View.VISIBLE
            }
        }

    } }
