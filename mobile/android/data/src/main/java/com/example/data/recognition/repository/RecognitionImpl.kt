package com.example.data.recognition.repository

import com.example.data.recognition.remote.RecognitionApi
import com.example.domain.common.BaseResult
import com.example.domain.recognition.model.Recognition
import com.example.domain.recognition.model.dto.*
import com.example.domain.recognition.repository.RecognitionRepository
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
import java.io.File
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
@ExperimentalCoroutinesApi
class RecognitionImpl @Inject constructor(
    private val recognitionApi: RecognitionApi,
) : RecognitionRepository {
    override fun getRecognitionTypes(url: String): Flow<BaseResult<GetRecognitionTypesResponse, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = recognitionApi.getRecognitionTypes(url)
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

    override fun addRecognition(url: String, addRecognitionRequest: AddRecognitionRequest): Flow<BaseResult<AddRecognitionResponse, String>> {
        return flow {
            //try {
                Timber.tag("response").e("response")

                val senderId: RequestBody = addRecognitionRequest.senderId?.toRequestBody("multipart/form-data".toMediaTypeOrNull())!!
                val recognitionTypeId: RequestBody = addRecognitionRequest.recognitionTypeId?.toRequestBody("multipart/form-data".toMediaTypeOrNull())!!
                val points = addRecognitionRequest.points!!
                val comment: RequestBody = addRecognitionRequest.comment?.toRequestBody("multipart/form-data".toMediaTypeOrNull())!!
                val visible = addRecognitionRequest.visible!!

                val usersList = ArrayList<RequestBody>()
                addRecognitionRequest.recepiantUsers?.forEach { rec ->
                    val recepiant : RequestBody = rec.toRequestBody("multipart/form-data".toMediaTypeOrNull())
                    usersList.add(recepiant)
                }

                val files = ArrayList<MultipartBody.Part>()
                addRecognitionRequest.files?.forEach { f ->
                    val requestFile: RequestBody =
                        RequestBody.create("multipart/form-data".toMediaTypeOrNull(), f)
                    //actualFile.asRequestBody("multipart/form-data".toMediaTypeOrNull())
                    val image = MultipartBody.Part.createFormData("files", f.name, requestFile)
                    files.add(image)
                }


                val response = if (files.isEmpty()){
                    Timber.tag("files").e("no files!")
                    recognitionApi.addRecongition(
                        url = url,
                        senderId = senderId,
                        recognitionTypeId = recognitionTypeId,
                        points = points,
                        comment = comment,
                        visible = visible,
                        recepiantUsers = usersList
                    )
                }else {
                    Timber.tag("files").e("with files!")
                    recognitionApi.addRecongition(
                        url = url,
                        senderId = senderId,
                        recognitionTypeId = recognitionTypeId,
                        points = points,
                        comment = comment,
                        visible = visible,
                        recepiantUsers = usersList,
                        files = files
                    )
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
            /*} catch (exception: Exception) {
                emit(BaseResult.ErrorUnknown())
            }*/
        }
    }

    override fun getRecognitionFeed(url: String, iduser: String): Flow<BaseResult<ArrayList<Recognition>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = recognitionApi.getRecongitionFeed(url, iduser)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    val list = ArrayList<Recognition>()
                    body.forEach {
                        val nbrLikes = it.userLikes?.size ?: 0
                        val isLiked = it.userLikes?.contains(iduser)
                        Timber.tag("recognition").e(it.toString())
                        list.add(
                            Recognition(
                                id = it.id,
                                sender = it.sender,
                                recognitionType = it.recognitionType,
                                dateCreation = it.dateCreation,
                                pointNumber = it.pointNumber,
                                comments = it.comments,
                                code = it.code,
                                isLiked = isLiked,
                                message = it.message,
                                recepiants = it.recepiants,
                                urlFiles = it.urlFiles,
                                userLikes = it.userLikes,
                                nbrLikes = nbrLikes,
                                userLikesInfo = it.userLikesInfo
                            )
                        )
                    }
                    emit(BaseResult.Success(list.toCollection(ArrayList())))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )
                    Timber.tag("error").e(err)
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("exception").e(exception)

                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override fun addLikeOrComment(url: String, addlikeOrCommentRequest: AddCommentOrLikeRecognitionRequest): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = recognitionApi.addCommentOrLike(url, addlikeOrCommentRequest)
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

    override fun getAllUsers(url: String): Flow<BaseResult<GetAllUsersResponse, String>> {
        return flow {
            try {
                val response = recognitionApi.getAllUsers(url)
                if (response.isSuccessful){
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                }else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            }catch (exception: Exception){
                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override fun getRecentlyRecognized(url: String): Flow<BaseResult<GetRecentlyRecognizedResponse, String>> {
        return flow {
            try {
                val response = recognitionApi.getListRecentlyRecognized(url)
                if (response.isSuccessful){
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                }else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    emit(BaseResult.ErrorWrongEntry())
                }
            }catch (exception: Exception){
                emit(BaseResult.ErrorUnknown())
            }
        }
    }
}