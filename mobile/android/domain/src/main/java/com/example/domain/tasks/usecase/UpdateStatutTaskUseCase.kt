package com.example.domain.tasks.usecase

import com.example.domain.common.BaseResult
import com.example.domain.tasks.model.dto.UpdateTaskRequest
import com.example.domain.tasks.repository.TasksRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class UpdateStatutTaskUseCase @Inject constructor(private val tasksRepository: TasksRepository) {
    suspend fun invoke(url: String, updateTaskRequest: UpdateTaskRequest)
            : Flow<BaseResult<Boolean, String>> {
        return tasksRepository.updateStatutTask(url, updateTaskRequest)
    }
}