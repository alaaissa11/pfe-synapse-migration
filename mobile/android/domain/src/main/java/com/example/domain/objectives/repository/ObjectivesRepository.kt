package com.example.domain.objectives.repository

import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.domain.objectives.model.dto.AddObjectifRequest
import com.example.domain.objectives.model.dto.UpdateStatutObjectifRequest
import kotlinx.coroutines.flow.Flow

interface ObjectivesRepository {
    fun getObjectiveFeed(url: String)
            : Flow<BaseResult<ArrayList<Objective>, String>>

    fun getObjectivesForManager(url: String, idUser: String)
            : Flow<BaseResult<ArrayList<Objective>, String>>

    fun getObjectivesForCollab(url: String, idUser: String)
            : Flow<BaseResult<ArrayList<Objective>, String>>

    fun updateStatutObjectif(url: String, updateTaskRequest: UpdateStatutObjectifRequest)
            : Flow<BaseResult<Boolean, String>>

    fun addObjectif(url: String, addObjectifRequest: AddObjectifRequest)
            : Flow<BaseResult<String, String>>
}