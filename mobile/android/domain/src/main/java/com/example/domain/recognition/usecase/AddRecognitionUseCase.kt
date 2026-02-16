package com.example.domain.recognition.usecase

import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddRecognitionRequest
import com.example.domain.recognition.model.dto.AddRecognitionResponse
import com.example.domain.recognition.repository.RecognitionRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class AddRecognitionUseCase @Inject constructor(private val recognitionRepository: RecognitionRepository) {
    suspend fun invoke(url: String, addRecognitionRequest: AddRecognitionRequest)
            : Flow<BaseResult<AddRecognitionResponse, String>> {
        return recognitionRepository.addRecognition(url, addRecognitionRequest)
    }
}