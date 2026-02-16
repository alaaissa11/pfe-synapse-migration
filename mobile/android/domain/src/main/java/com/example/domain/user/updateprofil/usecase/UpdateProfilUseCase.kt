package com.example.domain.user.updateprofil.usecase

import com.example.domain.common.BaseResult
import com.example.domain.user.updateprofil.dto.UpdateProfilRequest
import com.example.domain.user.updateprofil.dto.UpdateProfilResponse
import com.example.domain.user.updateprofil.repository.UpdateProfilRepository
import kotlinx.coroutines.flow.Flow
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class UpdateProfilUseCase @Inject constructor(private val updateProfilRepository: UpdateProfilRepository) {
    suspend fun invoke(url: String, iduser: String, updateProfilRequest: UpdateProfilRequest)
            : Flow<BaseResult<UpdateProfilResponse, String>> {
        return updateProfilRepository.updateprofil(url, iduser, updateProfilRequest)
    }
}