package com.example.domain.recognition.usecase

import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.GetAllUsersResponse
import com.example.domain.recognition.repository.RecognitionRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject

class GetAllUsersUseCase @Inject constructor(private val recognitionRepository: RecognitionRepository) {
    suspend fun invoke(url: String, )
            : Flow<BaseResult<GetAllUsersResponse, String>> {
        return recognitionRepository.getAllUsers(url)
    }
}