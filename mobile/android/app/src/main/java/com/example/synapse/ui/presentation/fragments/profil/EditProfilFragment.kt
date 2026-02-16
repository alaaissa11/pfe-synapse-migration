package com.example.synapse.ui.presentation.fragments.profil

import android.app.AlertDialog.*
import android.content.Context
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.net.Uri
import android.os.Bundle
import android.os.Environment
import android.view.View
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.core.content.FileProvider.getUriForFile
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.bumptech.glide.Glide
import com.canhub.cropper.*
import com.example.data.authentification.local.LocalUser
import com.example.data.authentification.local.todomainUser
import com.example.domain.common.BaseResult
import com.example.domain.user.authentification.model.User
import com.example.domain.user.updateprofil.dto.UpdateProfilRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentEditProfilBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.utils.FileUtil
import com.example.synapse.ui.presentation.utils.PermissionUtil
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import java.io.*


@AndroidEntryPoint
class EditProfilFragment :
    BaseFragment<FragmentEditProfilBinding>(FragmentEditProfilBinding::inflate) {
    private val viewModel: EditProfilViewModel by activityViewModels()

    var userChoosenTask = ""
    private var userImage : File? = null

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        initDialogLoading()
        setViews()

    }

    private fun setViews() {

        val user = SynapseApplication.user
        binding.lastname.setText(user?.nom)
        binding.firstname.setText(user?.prenom)
        binding.function.setText(user?.description)
        binding.bio.setText(user?.bio)
        Timber.tag("user").d(user.toString())

        if (!user?.profilePicture.isNullOrEmpty()){
            // Use Glide to set image link as pp
            Glide.with(requireContext())
                .asBitmap()
                .load(user?.profilePicture)
                .into(binding.imageView2)
        }

        activity?.onBackPressedDispatcher?.addCallback(viewLifecycleOwner, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                findNavController().popBackStack()
            }
        })

        binding.btnChangePic.setOnClickListener {
            selectImage(requireContext())
        }

        binding.boutonBack.setOnClickListener {
            findNavController().popBackStack()
        }
        binding.boutonSave.setOnClickListener {
            val firsname = binding.firstname.text.toString()
            val lastname = binding.lastname.text.toString()
            val bio = binding.bio.text.toString()
            val function = binding.function.text.toString()
            if (firsname.isNotEmpty())
                if (lastname.isNotEmpty()) {
                    if (userImage == null){
                        viewModel.updateProfil(
                            UpdateProfilRequest(
                                bio = bio,
                                nom = lastname,
                                prenom = firsname,
                            )
                        )
                    }else{
                        viewModel.updateProfil(
                            UpdateProfilRequest(
                                bio = bio,
                                nom = lastname,
                                prenom = firsname,
                                photoProfile = userImage
                            )
                        )
                        //Timber.tag("image").e(userImage)
                    }

                    collectUpdateProfil()

                } else {
                    showSnackbar(R.string.the_field_lastname_is_empty)
                }
            else {
                showSnackbar(R.string.the_field_firstname_is_empty)

            }
        }


    }

    private fun collectUpdateProfil() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.STARTED) {
                viewModel.updateprofil.collect {
                    when (it) {
                        is BaseResult.Success -> {
                            dialogLoading.dismiss()
                            val response = it.data

                            val localUser = LocalUser(
                                userId = response.userId ?: throw IllegalStateException("User ID cannot be null"),
                                nom = response.nom,
                                prenom = response.prenom,
                                responsibilityLevel = response.function?.responsabilityLevel,
                                description = response.function?.description,
                                bio = response.bio,
                                email = response.email,
                                phoneNumber = response.phoneNumber,
                                profilePicture = response.profilePicture,
                                role = response.role,
                                urlBackend = SynapseApplication.user?.urlBackend
                            )
                            SynapseApplication.user = localUser
                            viewModel.saveUserInLocal(localUser.todomainUser())
                            showSnackbar(R.string.profile_updated_succesfuly)
                            view?.findNavController()?.popBackStack()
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
                        is BaseResult.Init -> {
                            Timber.tag("Init").i("Init")
                        }
                        is BaseResult.NoContent -> {
                            Timber.tag("NoContent").i("NoContent")

                            showSnackbar(R.string.check_entries)
                            dialogLoading.dismiss()

                        }
                    }
                }
            }
        }

    }
    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == PermissionUtil.RC_FULL_STORAGE){
            if (grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
                if(userChoosenTask == requireContext().getString(R.string.dialog_photo_picker_option_camera))
                    launchImagePicker(includeCamera = true, includeGallery = false)
                else if(userChoosenTask == requireContext().getString(R.string.dialog_photo_picker_option_gallery))
                    launchImagePicker(includeCamera = false, includeGallery = true)
            } else {
                //code for deny
            }
        }
    }

    private val cropImage = registerForActivityResult(CropImageContract()) { result ->
        if (result.isSuccessful) {
            // use the returned uri
            result.uriContent?.let{ uri ->
                binding.imageView2.setImageURI(uri)
                userImage = context?.let { it -> FileUtil.getFile(it, uri) }
            }

        } else if (result.equals(CropImage.CancelledResult)) {
            showErrorMessage(R.string.cropping_cancelled)
        } else {
            showErrorMessage(R.string.cropping_failed)
        }
    }

    private fun selectImage(context: Context) {

        val camera = context.getString(R.string.dialog_photo_picker_option_camera)
        val gallery = context.getString(R.string.dialog_photo_picker_option_gallery)
        val cancel = context.getString(R.string.dialog_photo_picker_option_cancel)

        val items = arrayOf<CharSequence>(
            camera,
            gallery,
            cancel
        )
        val builder = Builder(context)
        builder.setTitle(context.getString(R.string.dialog_photo_picker_title))
        builder.setItems(items) { dialog, item ->
            if (items[item] == camera) {
                userChoosenTask = camera
                launchImagePicker(includeCamera = true, includeGallery = false)
                    //cameraIntent()
            } else if (items[item] == gallery) {
                userChoosenTask = gallery
                launchImagePicker(includeCamera = false, includeGallery = true)
                    //galleryIntent()
            } else if (items[item] == cancel) {
                dialog.dismiss()
            }
        }
        builder.show()
    }

    private fun launchImagePicker(includeCamera: Boolean, includeGallery: Boolean){

        activity?.let{
            PermissionUtil.checkStoragePermission(it){
                cropImage.launch(
                    options() {
                        setImageSource(includeGallery = includeGallery, includeCamera = includeCamera)
                        setAspectRatio(1, 1)
                        setFixAspectRatio(true)
                    }
                )
            }
        }?:run{
            Timber.tag("cameraIntent").w("unable to start camera with null activity")
        }
    }

    private fun showErrorMessage(messageResId: Int) {
        Toast.makeText(activity, "Crop failed: ${getString(messageResId)}", Toast.LENGTH_SHORT).show()
    }
}
