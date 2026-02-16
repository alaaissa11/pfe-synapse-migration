package com.example.data.tasks.repository

import com.example.data.tasks.remote.TasksApi
import com.example.domain.common.BaseResult
import com.example.domain.tasks.model.dto.UpdateTaskRequest
import com.example.domain.tasks.repository.TasksRepository
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import timber.log.Timber
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
@ExperimentalCoroutinesApi
class TasksImpl @Inject constructor(
    private val tasksApi: TasksApi,
) : TasksRepository {
    override fun updateStatutTask(url: String, updateTaskRequest: UpdateTaskRequest): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = tasksApi.updateTaskStatus(url, updateTaskRequest)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }

    }


}