package com.example.domain.objectives.usecase

import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.dto.UpdateStatutObjectifRequest
import com.example.domain.objectives.repository.ObjectivesRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class UpdateStatusObjectifUseCase @Inject constructor(private val objectiveRepository: ObjectivesRepository) {
    suspend fun invoke(url: String, updateStatutObjectifRequest: UpdateStatutObjectifRequest)
            : Flow<BaseResult<Boolean, String>> {
        return objectiveRepository.updateStatutObjectif(url, updateStatutObjectifRequest)
    }
}