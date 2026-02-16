package com.example.domain.recognition.repository

import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.*
import kotlinx.coroutines.flow.Flow

interface RecognitionRepository {
    fun getRecognitionTypes(url: String)
            : Flow<BaseResult<GetRecognitionTypesResponse, String>>

    fun addRecognition(url: String, addRecognitionRequest: AddRecognitionRequest)
            : Flow<BaseResult<AddRecognitionResponse, String>>

    fun getRecognitionFeed(url: String, iduser: String)
            : Flow<BaseResult<ArrayList<Recognition>, String>>


    fun addLikeOrComment(url: String, addlikeOrCommentRequest: AddCommentOrLikeRecognitionRequest)
            : Flow<BaseResult<Boolean, String>>

    fun getAllUsers(url: String)
            : Flow<BaseResult<GetAllUsersResponse, String>>

    fun getRecentlyRecognized(url: String)
            : Flow<BaseResult<GetRecentlyRecognizedResponse, String>>
}