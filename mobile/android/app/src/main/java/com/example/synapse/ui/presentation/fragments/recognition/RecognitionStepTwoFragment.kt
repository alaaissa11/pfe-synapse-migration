package com.example.synapse.ui.presentation.fragments.recognition

import android.app.AlertDialog
import android.app.Dialog
import android.content.Context
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.Window
import android.widget.Button
import android.widget.SeekBar
import android.widget.SeekBar.OnSeekBarChangeListener
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.fragment.app.activityViewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import androidx.navigation.findNavController
import androidx.navigation.fragment.findNavController
import com.canhub.cropper.CropImage
import com.canhub.cropper.CropImageContract
import com.canhub.cropper.options
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddRecognitionRequest
import com.example.synapse.R
import com.example.synapse.databinding.FragmentAddRecognitionStepTwoBinding
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.base.BaseFragment
import com.example.synapse.ui.presentation.fragments.recognition.adapters.GetTypeRecognitionItemExtended
import com.example.synapse.ui.presentation.fragments.recognition.adapters.UploadedFilesAdapter
import com.example.synapse.ui.presentation.fragments.recognition.listeners.FileItemListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionTypesItemListener
import com.example.synapse.ui.presentation.utils.FileUtil
import com.example.synapse.ui.presentation.utils.MarginItemDecoration
import com.example.synapse.ui.presentation.utils.PermissionUtil
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch
import timber.log.Timber
import java.io.*
import javax.inject.Inject

@AndroidEntryPoint
class RecognitionStepTwoFragment :
    BaseFragment<FragmentAddRecognitionStepTwoBinding>(FragmentAddRecognitionStepTwoBinding::inflate),
    RecognitionTypesItemListener, FileItemListener {

    @Inject
    lateinit var typesRecognitionadapter: TypesRecognitionAdapter
    private val typesRecognitionList = ArrayList<GetTypeRecognitionItemExtended>()
    @Inject
    lateinit var uploadedFilesAdapter: UploadedFilesAdapter
    private val uploadedFilesList = hashMapOf<String, File>()
    var selectedtypesRecognition: GetTypeRecognitionItemExtended? = null
    var selectedTypesLabel: String? = null
    private val viewModel: RecognitionStepTwoViewModel by activityViewModels()
    private var isvisible = false
    private var showPreview = false
    lateinit var dialogConfirmAddRecognition: Dialog

    var userChoosenTask = ""

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        typesRecognitionList.clear()
        initDialogLoading()
        setisInvisibleSwitch()
        setPreviewSwitch()
        viewModel.getRecognitionTypes()
        collectListofRecognitionTypes()
        setNavigation()
        setRecognitionTypesAdapter(typesRecognitionList)

        binding.boutonUpload.setOnClickListener {
            selectImage(requireContext())
        }

        initPointPicker()
    }

    private fun initPointPicker() {
        val userId = SynapseApplication.user?.userId ?: return // si null on quitte

        viewModel.getPoints(userId.toString(), viewLifecycleOwner.lifecycle) { result ->
            when (result) {
                is BaseResult.Loading -> {
                    // Optionnel : afficher un loader
                    Timber.d("Chargement des points...")
                }
                is BaseResult.Success -> {
                    val pointToGive = result.data ?: 0
                    Timber.d("Points récupérés: $pointToGive")

                    SynapseApplication.pointsToGive = pointToGive

                    // Met à jour UI ici, en s'assurant d'être sur le thread UI
                    binding.addPointRemaining.text = getString(R.string.points_to_add, pointToGive)
                    binding.addPointSeekbar.max = pointToGive

                    binding.addPointSeekbar.setOnSeekBarChangeListener(object : OnSeekBarChangeListener {
                        override fun onProgressChanged(seekBar: SeekBar, progress: Int, fromUser: Boolean) {
                            binding.addPointPickerText.text = getString(R.string.points_number, progress)
                            val remainingPoints = pointToGive - progress
                            binding.addPointRemaining.text = getString(R.string.points_to_add, remainingPoints)
                        }
                        override fun onStartTrackingTouch(seekBar: SeekBar) {}
                        override fun onStopTrackingTouch(seekBar: SeekBar) {
                            Timber.d("SeekBar stopped at progress: ${seekBar.progress}")
                        }
                    })

                    binding.addPointPlusBtn.setOnClickListener {
                        binding.addPointSeekbar.incrementProgressBy(1)
                    }
                    binding.addPointMinusBtn.setOnClickListener {
                        binding.addPointSeekbar.incrementProgressBy(-1)
                    }
                }
                is BaseResult.ErrorUnknown -> {
                    Timber.e("Erreur récupération points : ")
                    // Optionnel : afficher un message d’erreur à l’utilisateur
                }
            }
        }
    }


    private fun getArgument(): Array<Peer> {
        var list = emptyArray<Peer>()
        arguments.let {
            list = RecognitionStepTwoFragmentArgs.fromBundle(it!!).selectedPeers
        }
        return list
    }

    private fun verifyselectedTypefOfRecognition(): Boolean {
        return selectedtypesRecognition != null
    }

    private fun verifyNumberOfPoints(): Boolean {
        val nbrPoints = binding.addPointSeekbar.progress
        if(nbrPoints > 0) {
            return if(nbrPoints <= SynapseApplication.pointsToGive){
                true
            }else{
                showSnackbar(R.string.insufficient_nbr_of_pts)
                false
            }
        }

        showSnackbar(R.string.verify_nbr_of_pts)
        return false
    }

    fun setNavigation() {
        binding.boutonSubmit.setOnClickListener {
            Timber.tag("canNavigate").i("yes")
            if (verifyselectedTypefOfRecognition()) {
                if (verifyNumberOfPoints()) {
                    Timber.tag("canNavigate2").i("canNavigate2")
                    val commentaire = binding.textinputComment.text.toString()
                    val listofpeers = getArgument().toList()
                    val points = binding.addPointSeekbar.progress
                    val listOfIds = listofpeers.map {
                        it.userId!!
                    }
                    Timber.tag("array").d(listofpeers.toString())
                    val addRecognitionRequest = AddRecognitionRequest(
                        comment = commentaire,
                        points = points,
                        senderId = SynapseApplication.user?.userId,
                        recepiantUsers = listOfIds,
                        visible = isvisible,
                        recognitionTypeId = selectedtypesRecognition?.id,
                        files = uploadedFilesList.values.toList()
                    )
                    if (showPreview) {
                        val action =
                            RecognitionStepTwoFragmentDirections.actionRecognitionStepTwoFragmentToRecognitionPreviewFragment(
                                addRecognitionRequest, listofpeers.toTypedArray(), selectedTypesLabel
                            )
                        view?.findNavController()
                            ?.navigate(action)
                    } else {
                        initDialogConfirmAddRecognition(addRecognitionRequest)
                        dialogConfirmAddRecognition.show()

                    }
                }
            } else {
                showSnackbar(R.string.please_select_a_rec_type)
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


    private fun collectListofRecognitionTypes() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.recognitiontypes.collect { it ->
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            Timber.tag("success").e("success")
                            val listofRecognitionsRemote = it.data
                            listofRecognitionsRemote.forEach { type ->
                                typesRecognitionList.add(
                                    GetTypeRecognitionItemExtended(
                                        type.code,
                                        type.iconPath,
                                        type.id,
                                        type.libelle,
                                        0,
                                        false,
                                        type.url
                                    )
                                )
                            }
                            setRecognitionTypesAdapter(typesRecognitionList)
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

    private fun collectAddRecognition() {
        viewLifecycleOwner.lifecycleScope.launch {
            viewLifecycleOwner.repeatOnLifecycle(Lifecycle.State.CREATED) {
                viewModel.addrecognition.collect { it ->
                    when (it) {
                        is BaseResult.Success -> {
                            Timber.tag("success").e("success")
                            dialogLoading.dismiss()
                            showSnackbar(R.string.rec_added_succesfuly)
                            val action =
                                RecognitionStepTwoFragmentDirections.actionRecognitionStepTwoFragmentToHomeFragment()
                            findNavController().navigate(action)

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

    private fun initDialogConfirmAddRecognition(addRecognitionRequest: AddRecognitionRequest?) {
        val dialogBuilder = AlertDialog.Builder(context)
        val dialogView =
            LayoutInflater.from(context).inflate(R.layout.dialog_confirm_add_recognition, null)
        dialogBuilder.setView(dialogView)
        dialogConfirmAddRecognition = dialogBuilder.create()
        dialogConfirmAddRecognition.requestWindowFeature(Window.FEATURE_NO_TITLE)
        dialogConfirmAddRecognition.window!!.setBackgroundDrawableResource(R.drawable.background_dialog)
        dialogConfirmAddRecognition.setCancelable(true)
        val confirmButton = dialogView.findViewById<Button>(R.id.yes)
        val dismissButton = dialogView.findViewById<Button>(R.id.no)
        confirmButton.setOnClickListener {
            dialogConfirmAddRecognition.dismiss()
            initDialogLoading()
            collectAddRecognition()

            addRecognitionRequest?.let {
                viewModel.addRecognition(
                    it
                )
                //Timber.tag("request").e(it.toString())
            }

        }
        dismissButton.setOnClickListener {
            dialogConfirmAddRecognition.dismiss()
        }
    }


    fun setisInvisibleSwitch() {
        binding.switchisInvisible.setOnCheckedChangeListener { _, isChecked ->
            isvisible = isChecked
        }
    }

    fun setPreviewSwitch() {
        binding.switchPreview.setOnCheckedChangeListener { buttonView, isChecked ->
            showPreview = isChecked
        }

    }

    private fun setRecognitionTypesAdapter(items: ArrayList<GetTypeRecognitionItemExtended>) {

        typesRecognitionadapter.setData(items)
        typesRecognitionadapter.setOnClickListener(this)
        typesRecognitionadapter.notifyItemInserted(0)
        binding.recyclerViewTypes.apply {
            adapter = typesRecognitionadapter
            addItemDecoration(MarginItemDecoration(1))
        }
    }

    private fun setUploadedFilesAdapter(items: List<String>){

        uploadedFilesAdapter.setData(items)
        uploadedFilesAdapter.setOnClickListener(this)
        uploadedFilesAdapter.notifyItemInserted(0)
        binding.recyclerViewFiles.apply {
            adapter = uploadedFilesAdapter
            addItemDecoration(MarginItemDecoration(1))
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
            result.uriContent?.let{
                handleImageResult(it)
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
        val builder = AlertDialog.Builder(context)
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


    private fun handleImageResult(uri: Uri?) {
        uri?.let {

            context?.let { cxt -> FileUtil.getFile(cxt, it) }?.let{ imageFile ->
                val name = imageFile.name
                if (!uploadedFilesList.containsKey(name)){
                    uploadedFilesList[name] = imageFile
                    setUploadedFilesAdapter(uploadedFilesList.keys.toList())
                    Timber.tag("handleImageResult").d("file name = $name")
                }else{
                    Timber.tag("handleImageResult").w("$name already exists")
                }
            }?: run {
                Timber.tag("handleImageResult").w("Error when retrieving file")
            }


        }
    }

    override fun clickonRecognitionType(position: Int) {
        selectedtypesRecognition = typesRecognitionList[position]
        selectedTypesLabel = typesRecognitionList[position].libelle
        // if selectyed peers list already has the element and the user clicks on it , it becomes unselected so we must remove it from the
        // list otherwise we keep it in the list
        Timber.tag("click on peer").e("click on peer")
    }

    override fun clickOnFile(position: Int, item : String) {
        uploadedFilesAdapter.deleteItem(position)
        uploadedFilesList.remove(item)
        Timber.tag("onclick").e("delete item at position : $position and value = $item")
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
