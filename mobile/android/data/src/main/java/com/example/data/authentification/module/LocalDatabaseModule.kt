package com.example.data.authentification.module
import android.app.Application
import android.content.Context
import androidx.room.Room
import com.example.data.authentification.local.LocalDatabase
import com.example.data.authentification.local.UserRoomDao
import dagger.Module
import dagger.Provides
import dagger.hilt.InstallIn
import dagger.hilt.components.SingletonComponent
import javax.inject.Singleton

@Module
@InstallIn(SingletonComponent::class)
object LocalDatabaseModule {
    @Singleton
    @Provides
    fun provideRoomDB(context: Application): LocalDatabase {
        return Room.databaseBuilder(
            context.applicationContext,
            LocalDatabase::class.java, "local_db"
        ).fallbackToDestructiveMigration()
            .build()
    }

    @Provides
    fun provideUserDao(database: LocalDatabase): UserRoomDao {
        return database.userRoomDao()
    }


}