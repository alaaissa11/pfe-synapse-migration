package com.example.domain.objectives.usecase

import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.dto.AddObjectifRequest
import com.example.domain.objectives.repository.ObjectivesRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class AddObjectifUseCase @Inject constructor(private val objectiveRepository: ObjectivesRepository) {
    suspend fun invoke(url: String, addObjectifRequest: AddObjectifRequest)
            : Flow<BaseResult<String, String>> {
        return objectiveRepository.addObjectif(url, addObjectifRequest)
    }
}