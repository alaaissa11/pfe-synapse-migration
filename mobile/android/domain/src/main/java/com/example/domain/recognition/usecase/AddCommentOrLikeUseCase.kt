package com.example.domain.recognition.usecase

import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.dto.AddCommentOrLikeRecognitionRequest
import com.example.domain.recognition.repository.RecognitionRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class AddCommentOrLikeUseCase @Inject constructor(private val recognitionRepository: RecognitionRepository) {
    suspend fun invoke(url: String, addCommentOrLikeRecognitionRequest: AddCommentOrLikeRecognitionRequest)
            : Flow<BaseResult<Boolean, String>> {
        return recognitionRepository.addLikeOrComment(url, addCommentOrLikeRecognitionRequest)
    }
}