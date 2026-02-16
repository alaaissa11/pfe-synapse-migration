package com.example.synapse.ui.presentation.fragments.recognition

import androidx.annotation.IntDef

@Target(AnnotationTarget.CLASS, AnnotationTarget.PROPERTY, AnnotationTarget.TYPE)
@IntDef(
    EntranceType.ENTRANCE_TYPE_TAB,
    EntranceType.ENTRANCE_TYPE_HOME
)
@Retention(AnnotationRetention.SOURCE)
annotation class EntranceType {
    companion object{
        const val ENTRANCE_TYPE_TAB : Int = 0x01
        const val ENTRANCE_TYPE_HOME : Int = 0x02
    }
}
