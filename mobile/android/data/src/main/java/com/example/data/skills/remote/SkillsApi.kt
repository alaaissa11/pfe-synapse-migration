package com.example.data.skills.remote

import com.example.domain.skills.model.dto.GetAllSkillsResponse
import retrofit2.Response
import retrofit2.http.GET
import retrofit2.http.Url

interface SkillsApi {
    @GET
    suspend fun getAllskills(
        @Url url: String
    ): Response<GetAllSkillsResponse>
}