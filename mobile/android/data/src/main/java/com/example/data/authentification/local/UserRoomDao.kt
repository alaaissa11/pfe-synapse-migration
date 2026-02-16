package com.example.data.authentification.local

import androidx.room.Dao
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import androidx.room.Update


@Dao
interface UserRoomDao {
    @Query("SELECT * FROM localuser")
    suspend fun getAll(): List<LocalUser>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsert(user: LocalUser): Long


    @Query("SELECT * FROM localuser WHERE userId = :userId")
    suspend fun getUserById(userId : String): LocalUser?

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(user: LocalUser)

    @Update
    suspend fun update(user: LocalUser)

    @Query("DELETE FROM localuser")
    suspend fun deleteUser()
}