package com.example.domain.skills.repsoitory

import com.example.domain.common.BaseResult
import com.example.domain.skills.model.dto.GetAllSkillsResponse
import kotlinx.coroutines.flow.Flow

interface SkillsRepository {
    fun getAllSkills(url: String)
            : Flow<BaseResult<GetAllSkillsResponse, String>>
}