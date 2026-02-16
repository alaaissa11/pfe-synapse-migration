package com.example.domain.recognition.usecase

import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.repository.RecognitionRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetRecognitionFeedUseCase @Inject constructor(private val recognitionRepository: RecognitionRepository) {
    suspend fun invoke(url: String, idUser: String)
            : Flow<BaseResult<ArrayList<Recognition>, String>> {
        return recognitionRepository.getRecognitionFeed(url, idUser)
    }
}