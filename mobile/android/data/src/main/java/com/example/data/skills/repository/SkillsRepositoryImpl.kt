package com.example.data.skills.repository

import com.example.data.skills.remote.SkillsApi
import com.example.domain.common.BaseResult
import com.example.domain.skills.model.dto.GetAllSkillsResponse
import com.example.domain.skills.repsoitory.SkillsRepository
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import timber.log.Timber
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
@ExperimentalCoroutinesApi
class SkillsRepositoryImpl @Inject constructor(
    private val skillsApi: SkillsApi,
) : SkillsRepository {
    override fun getAllSkills(url: String): Flow<BaseResult<GetAllSkillsResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = skillsApi.getAllskills(url)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }
        }

    }

}