package com.example.domain.tasks.repository

import com.example.domain.common.BaseResult
import com.example.domain.tasks.model.dto.UpdateTaskRequest
import kotlinx.coroutines.flow.Flow

interface TasksRepository {
    fun updateStatutTask(url: String, updateTaskRequest: UpdateTaskRequest)
            : Flow<BaseResult<Boolean, String>>
}