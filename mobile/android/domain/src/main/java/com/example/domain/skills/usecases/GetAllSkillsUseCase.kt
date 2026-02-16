package com.example.domain.skills.usecases

import com.example.domain.common.BaseResult
import com.example.domain.skills.model.dto.GetAllSkillsResponse
import com.example.domain.skills.repsoitory.SkillsRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class GetAllSkillsUseCase @Inject constructor(private val skillsRepository: SkillsRepository) {
    suspend fun invoke(url: String)
            : Flow<BaseResult<GetAllSkillsResponse, String>> {
        return skillsRepository.getAllSkills(url)
    }
}