package com.example.domain.objectives.usecase

import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.domain.objectives.repository.ObjectivesRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetObjectivesForManagerUseCase @Inject constructor(private val objectiveRepository: ObjectivesRepository) {
    suspend fun invoke(url: String, isUser: String)
            : Flow<BaseResult<ArrayList<Objective>, String>> {
        return objectiveRepository.getObjectivesForManager(url, isUser)
    }
}