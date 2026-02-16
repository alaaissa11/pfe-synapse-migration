package com.example.domain.recognition.usecase

import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.GetRecognitionTypesResponse
import com.example.domain.recognition.repository.RecognitionRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetRecognitonTypeUseCase @Inject constructor(private val recognitionRepository: RecognitionRepository) {
    suspend fun invoke(url: String, )
            : Flow<BaseResult<GetRecognitionTypesResponse, String>> {
        return recognitionRepository.getRecognitionTypes(url)
    }
}