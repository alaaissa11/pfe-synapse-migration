package com.example.data.objectives.remote

import com.example.domain.objectives.model.dto.AddObjectifRequest
import com.example.domain.objectives.model.dto.GetAllObjectivesResponse
import com.example.domain.objectives.model.dto.UpdateStatutObjectifRequest
import retrofit2.Response
import retrofit2.http.*

interface ObjectivesApi {
    @GET
    suspend fun getAllObjectives(
        @Url url: String
    ): Response<GetAllObjectivesResponse>

    @GET
    suspend fun getObjectiveCollab(
        @Url url: String,
        @Query("Id") Id: String
    ): Response<GetAllObjectivesResponse>

    @GET
    suspend fun getObjectivesManager(
        @Url url: String,
        @Query("Id") Id: String
    ): Response<GetAllObjectivesResponse>

    @PUT
    suspend fun updateStatutObjectif(
        @Url url: String,
        @Body updateStatutObjectifRequest: UpdateStatutObjectifRequest
    ): Response<Boolean>

    @POST
    suspend fun addObjectif(
        @Url url: String,
        @Body addObjectifRequest: AddObjectifRequest
    ): Response<String>
}