package com.example.data.authentification.local

import androidx.room.Database
import androidx.room.RoomDatabase
import com.example.data.authentification.local.LocalUser

@Database(entities = [LocalUser::class], version = 2, exportSchema = false)
abstract class LocalDatabase : RoomDatabase() {
    abstract fun userRoomDao(): UserRoomDao
}
