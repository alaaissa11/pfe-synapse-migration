package com.example.data.common.local

import android.app.Application
import android.content.Context
import androidx.datastore.core.DataStore
import androidx.datastore.preferences.core.Preferences
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class UserData @Inject constructor(val context: Application) {

    private val Context.dataStore: DataStore<Preferences> by preferencesDataStore(name = USER_PREFERENCES_NAME)
    private val Context.dataStoreFirebase: DataStore<Preferences> by preferencesDataStore(name = TOKEN_SETTINGD)

    suspend fun saveUserID(userid: String) {
        context.dataStore.edit { preferences ->
            preferences[KEY_USERID] = userid
        }
    }

    val userid: Flow<String>
        get() = context.dataStore.data.map { preferences ->
            preferences[KEY_USERID] ?: ""
        }

    suspend fun saveIsloggedIn(isloggedin: Boolean) {
        context.dataStore.edit { preferences ->
            preferences[IS_LOGGED_IN] = isloggedin
        }
    }

    val isloggedIn: Flow<Boolean>
        get() = context.dataStore.data.map { preferences ->
            preferences[IS_LOGGED_IN] ?: false
        }

    suspend fun saveToken(token: String) {
        context.dataStoreFirebase.edit { preferences ->
            preferences[TOKEN] = token
        }
    }

    val token: Flow<String>
        get() = context.dataStoreFirebase.data.map { preferences ->
            preferences[TOKEN] ?: ""
        }


    companion object {
        const val USER_PREFERENCES_NAME = "USER_PREFERENCES_NAME"
        const val TOKEN_SETTINGD = "TOKEN_SETTINGD"

        val KEY_USERID = stringPreferencesKey("USERID")
        val IS_LOGGED_IN = booleanPreferencesKey("IS_LOGGED_IN")
        val TOKEN = stringPreferencesKey("TOKEN")


    }
}