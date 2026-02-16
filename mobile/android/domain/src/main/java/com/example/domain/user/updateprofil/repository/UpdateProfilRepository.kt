package com.example.domain.user.updateprofil.repository

import com.example.domain.common.BaseResult
import com.example.domain.user.updateprofil.dto.UpdateProfilRequest
import com.example.domain.user.updateprofil.dto.UpdateProfilResponse
import kotlinx.coroutines.flow.Flow

interface UpdateProfilRepository {
    suspend fun updateprofil(url: String, userid: String, updateprofilRequest: UpdateProfilRequest)
            : Flow<BaseResult<UpdateProfilResponse, String>>
}