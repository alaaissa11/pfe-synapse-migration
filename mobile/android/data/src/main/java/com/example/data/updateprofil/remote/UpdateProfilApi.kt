package com.example.data.updateprofil.remote

import com.example.domain.user.updateprofil.dto.UpdateProfilRequest
import com.example.domain.user.updateprofil.dto.UpdateProfilResponse
import okhttp3.MultipartBody
import okhttp3.RequestBody
import retrofit2.Response
import retrofit2.http.*

interface UpdateProfilApi {
    @PUT
    @Multipart
    suspend fun updateprofil(
        @Url url: String,
        @Part("userId") userId: RequestBody,
        @Part("Nom") nom: RequestBody? = null,
        @Part("Prenom") prenom: RequestBody? = null,
        @Part("Email") email: RequestBody? = null,
        @Part("Bio") bio: RequestBody? = null,
        @Part PhotoProfile: MultipartBody.Part? = null,
        @Part("FunctionId") functionId: RequestBody? = null,
        @Part("PhoneNumber") phoneNumber: RequestBody? = null,
    ): Response<UpdateProfilResponse>
}