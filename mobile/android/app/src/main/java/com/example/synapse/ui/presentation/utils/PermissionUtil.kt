package com.example.synapse.ui.presentation.utils

import android.Manifest
import android.app.Activity
import com.example.synapse.R
import pub.devrel.easypermissions.EasyPermissions

object PermissionUtil {

    const val RC_FULL_STORAGE = 123

    fun checkStoragePermission(activity : Activity, onPermissionGranted : () -> Unit ){
        if (EasyPermissions.hasPermissions(activity, Manifest.permission.READ_EXTERNAL_STORAGE,
                Manifest.permission.WRITE_EXTERNAL_STORAGE)) {
            onPermissionGranted.invoke()
        }else{
            EasyPermissions.requestPermissions(activity, activity.getString(R.string.rationale_camera),
                RC_FULL_STORAGE, Manifest.permission.READ_EXTERNAL_STORAGE,
                Manifest.permission.WRITE_EXTERNAL_STORAGE);
        }
    }
}