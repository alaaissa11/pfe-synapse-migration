package com.example.synapse.ui.presentation.utils

import android.content.Context
import android.content.res.Resources
import com.example.synapse.R

object IconsUtility {
    fun getDrawableRessourceId(iconpath: String?, ctx: Context): Int {
        val resources: Resources = ctx.resources
        var resourceId: Int = R.drawable.open_to_criticsm
        iconpath?.let {
            resourceId = resources.getIdentifier(
                iconpath,
                "drawable",
                ctx.packageName
            )
        }
        return resourceId
    }
}