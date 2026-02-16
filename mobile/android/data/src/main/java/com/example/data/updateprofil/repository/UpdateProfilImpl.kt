package com.example.data.updateprofil.repository

import com.example.data.updateprofil.remote.UpdateProfilApi
import com.example.domain.common.BaseResult
import com.example.domain.user.updateprofil.dto.UpdateProfilRequest
import com.example.domain.user.updateprofil.dto.UpdateProfilResponse
import com.example.domain.user.updateprofil.repository.UpdateProfilRepository
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken
import kotlinx.coroutines.ExperimentalCoroutinesApi
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.flow
import okhttp3.MediaType.Companion.toMediaTypeOrNull
import okhttp3.MultipartBody
import okhttp3.RequestBody
import okhttp3.RequestBody.Companion.toRequestBody
import timber.log.Timber
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
@ExperimentalCoroutinesApi
class UpdateProfilImpl @Inject constructor(
    private val updateprofilApi: UpdateProfilApi,
) : UpdateProfilRepository {
    override suspend fun updateprofil(
        url: String,
        userid: String,
        updateprofilRequest: UpdateProfilRequest
    ): Flow<BaseResult<UpdateProfilResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                var image: MultipartBody.Part? = null
                val actualFile = updateprofilRequest.photoProfile

                val userId: RequestBody = userid.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                val nom: RequestBody? = updateprofilRequest.nom?.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                val prenom: RequestBody? = updateprofilRequest.prenom?.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                val email: RequestBody? = updateprofilRequest.email?.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                val bio: RequestBody? = updateprofilRequest.bio?.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                val functionId: RequestBody? = updateprofilRequest.functionId?.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                val phone: RequestBody? = updateprofilRequest.phoneNumber?.toRequestBody("multipart/form-data".toMediaTypeOrNull())

                if (actualFile != null){
                    val requestFile: RequestBody =
                        RequestBody.create("multipart/form-data".toMediaTypeOrNull(), actualFile)
                    //actualFile.asRequestBody("multipart/form-data".toMediaTypeOrNull())

                    image = MultipartBody.Part.createFormData("PhotoProfile", actualFile.name, requestFile)
                }

                val response = if (image != null){
                    updateprofilApi.updateprofil(
                        url = url,
                        userId = userId,
                        nom = nom!!,
                        prenom = prenom!!,
                        bio = bio!!,
                        PhotoProfile = image)
                } else {
                    updateprofilApi.updateprofil(
                        url = url,
                        userId = userId,
                        nom = nom!!,
                        prenom = prenom!!,
                        bio = bio!!)
                }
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
                Timber.tag("update").e(exception.message.toString())
            }
        }
    }
}