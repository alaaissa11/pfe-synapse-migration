package com.example.data.recognition.remote

import com.example.domain.recognition.model.dto.*
import okhttp3.MultipartBody
import okhttp3.RequestBody
import retrofit2.Response
import retrofit2.http.*

interface RecognitionApi {
    @GET
    suspend fun getRecognitionTypes(
        @Url url: String
    ): Response<GetRecognitionTypesResponse>

    @POST
    @Multipart
    suspend fun addRecongition(
        @Url url: String,
        @Part("senderId") senderId: RequestBody,
        @Part("recognitionTypeId") recognitionTypeId: RequestBody,
        @Part("points") points: Int,
        @Part("comment") comment: RequestBody,
        @Part("visible") visible: Boolean,
        @Part("recepiantUsers") recepiantUsers: @JvmSuppressWildcards ArrayList<RequestBody>,
        @Part files: @JvmSuppressWildcards ArrayList<MultipartBody.Part>? = null
    ): Response<AddRecognitionResponse>

    @GET
    suspend fun getRecongitionFeed(
        @Url url: String,
        @Query("userId") idUser: String
    ): Response<GetRecognitionfeedResponse>

    @POST
    suspend fun addCommentOrLike(
        @Url url: String,
        @Body addCommentOrLikeRecognitionRequest: AddCommentOrLikeRecognitionRequest
    ): Response<Boolean>

    @GET
    suspend fun getAllUsers(
        @Url url: String
    )
    : Response<GetAllUsersResponse>

    @GET
    suspend fun getListRecentlyRecognized(
        @Url url: String
    )
    : Response<GetRecentlyRecognizedResponse>

}