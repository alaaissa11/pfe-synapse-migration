package com.example.synapse.ui.presentation.fragments.signin

import android.content.Context
import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.fragment.findNavController
import com.example.data.authentification.local.LocalUser
import com.example.data.common.preferences.PreferencesManager
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.dto.Company
import com.example.synapse.R
import com.example.synapse.databinding.FragmentChooseTenantBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.signin.adapters.TenantAdapter
import com.example.synapse.ui.presentation.fragments.signin.listeners.TenantListener
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import javax.inject.Inject

@AndroidEntryPoint
class FragmentChooseTenant :
    BaseFragment<FragmentChooseTenantBinding>(FragmentChooseTenantBinding::inflate),
    TenantListener {

    private val viewModel: ChooseTenantViewModel by activityViewModels()

    @Inject
    lateinit var tenantAdapter: TenantAdapter
    private var tenantList = ArrayList<Company>()
    private var selectedTenantList = ArrayList<Company>()

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        tenantList.clear()

        setNavigation()
        setTenantsAdapter(tenantList)
        viewModel.getUserFromLocal()
    }

    private fun setNavigation() {
        val navController = findNavController()
        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                navController.popBackStack()
            }
        })
        binding.boutonBack.setOnClickListener {
            navController.popBackStack()
        }
        binding.boutonSend.setOnClickListener {
            if (selectedTenantList.isNotEmpty()) {
                initDialogLoading()
                collectUserFromLocal()
                dialogLoading.show()
            } else {
                showSnackbar(R.string.please_choose_a_tenant)
            }
        }
    }

    private fun collectUserFromLocal() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.localUser.collect {
                    Timber.tag("user_local").e(it.toString())
                    Timber.tag("remote_local").e(selectedTenantList.last().user.toString())
                    if (!it.userId.isNullOrEmpty()) {
                        if (it.userId != selectedTenantList.last().user?.userId) {
                            unsubscribeUserFromTopic(it.userId!!)
                            Timber.tag("user_local").e("local is not identical to remote")
                        } else {
                            Timber.tag("user_local").e("local identical to remote")
                            saveUserInLocal(selectedTenantList.last())
                        }
                    } else {
                        subscribeUserToTopic(selectedTenantList.last().user?.userId!!)
                        Timber.tag("user_local").e("null!!!!")
                    }
                }
            }
        }
    }

    private fun subscribeUserToTopic(userId: String) {
        val msg = "Simulation: Subscribed to topic $userId"
        saveUserInLocal(selectedTenantList.last())
        Timber.tag("local_messaging").e(msg)
        Toast.makeText(requireContext(), msg, Toast.LENGTH_SHORT).show()
    }

    private fun unsubscribeUserFromTopic(userId: String) {
        val msg = "Simulation: Unsubscribed from topic $userId"
        subscribeUserToTopic(selectedTenantList.last().user?.userId!!)
        Timber.tag("local_messaging").e(msg)
        Toast.makeText(requireContext(), msg, Toast.LENGTH_SHORT).show()
    }

    private fun saveUserInLocal(user: Company) {
        val localUser = LocalUser(
            responsibilityLevel = user.user?.function?.responsabilityLevel,
            description = user.user?.function?.description,
            profilePicture = user.user?.profilePicture,
            phoneNumber = user.user?.phoneNumber,
            email = user.user?.email,
            bio = user.user?.bio,
            prenom = user.user?.prenom,
            userId = user.user?.userId?:"",
            nom = user.user?.nom,
            urlBackend = user.urlBackend + "api/"
        )
        setLoggedInStatus(true)
        SynapseApplication.user = localUser
        PreferencesManager.getInstance(requireContext()).userID = localUser.userId
        viewModel.saveUserInLocal(localUser)
        dialogLoading.dismiss()
        findNavController().navigate(R.id.action_global_homeHostFragment)
    }

    private fun setLoggedInStatus(status: Boolean) {
        PreferencesManager.getInstance(requireContext()).isUserConnected = status
    }

    private fun setTenantsAdapter(items: ArrayList<Company>) {
        tenantAdapter.setData(items.toList())
        tenantAdapter.setOnClickListener(this)
        tenantAdapter.notifyItemInserted(0)
        binding.recyclerViewTenant.apply {
            adapter = tenantAdapter
        }
    }

    override fun clickonTenant(position: Int) {
        val selectedTenant = tenantList[position]
        if (!selectedTenant.isSelected) addSelectedItemToList(selectedTenant, position)
    }

    private fun addSelectedItemToList(selectedTenant: Company, position: Int) {
        if (selectedTenantList.contains(selectedTenant)) {
            selectedTenantList.remove(selectedTenant)
        } else {
            selectedTenantList.clear()
            selectedTenantList.add(tenantList[position])
        }
    }
}
