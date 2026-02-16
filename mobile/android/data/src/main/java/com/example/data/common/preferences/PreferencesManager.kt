package com.example.data.common.preferences

import android.content.Context
import androidx.core.content.edit

class PreferencesManager private constructor(context: Context) {

    var isFirstRun : Boolean
        get() = pref.getBoolean(IS_FIRST_RUN, true)
        set(value) = pref.edit { putBoolean(IS_FIRST_RUN, value) }

    var userID : String?
        get() = pref.getString(USER_ID, null)
        set(value) = pref.edit { putString(USER_ID, value) }

    var isUserConnected : Boolean
        get() = pref.getBoolean(IS_USER_CONNECTED, false)
        set(value) = pref.edit { putBoolean(IS_USER_CONNECTED, value) }

    var token : String?
        get() = pref.getString(TOKEN, "")
        set(value) = pref.edit { putString(TOKEN, value) }

    var notificationStatus : Boolean
        get() = pref.getBoolean(NOTIFICATION_STATUS, true)
        set(value) = pref.edit { putBoolean(NOTIFICATION_STATUS, value) }

    var deactivationPeriod : Int
        get() = pref.getInt(NOTIFICATION_PERIOD_POS, -1)
        set(value) = pref.edit { putInt(NOTIFICATION_PERIOD_POS, value) }

    var endMuteDate : Long
        get() = pref.getLong(NOTIFICATION_END_MUTE_DATE, 0L)
        set(value) = pref.edit { putLong(NOTIFICATION_END_MUTE_DATE, value) }

    var dateOfLastReset : Long
        get() = pref.getLong(DATE_LAST_RESET_POINTS, 0L)
        set(value) = pref.edit { putLong(DATE_LAST_RESET_POINTS, value) }

    // ---------------------------------------------------------------------------------------------

    private val pref = context.getSharedPreferences(SHARED_PREFERENCES, Context.MODE_PRIVATE)

    fun clear() = pref.edit { clear() }

    companion object : SingletonHolder<PreferencesManager, Context>(::PreferencesManager) {
        private const val SHARED_PREFERENCES = "SHARED_PREFERENCES"

        private const val IS_FIRST_RUN = "is_first_run"
        private const val USER_ID = "stored_user_id"
        private const val IS_USER_CONNECTED = "is_user_connected"
        private const val TOKEN = "token"
        private const val NOTIFICATION_STATUS = "notification_status"
        private const val NOTIFICATION_PERIOD_POS = "notification_period_position"
        private const val NOTIFICATION_END_MUTE_DATE = "notification_end_mute_date"
        private const val DATE_LAST_RESET_POINTS = "date_last_reset_points"
    }
}