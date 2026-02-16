package com.example.data.objectives.repository

import com.example.data.objectives.remote.ObjectivesApi
import com.example.domain.common.BaseResult
import com.example.domain.objectives.model.Objective
import com.example.domain.objectives.model.dto.AddObjectifRequest
import com.example.domain.objectives.model.dto.UpdateStatutObjectifRequest
import com.example.domain.objectives.repository.ObjectivesRepository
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
class ObjectiveImpl @Inject constructor(
    private val objectiveApi: ObjectivesApi,
) : ObjectivesRepository {
    override fun getObjectiveFeed(url: String): Flow<BaseResult<ArrayList<Objective>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = objectiveApi.getAllObjectives(url)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    var list = ArrayList<Objective>()
                    body.forEach { objective ->
                        var finishedtasks = objective.tasks?.filter {
                            it.done!!
                        }?.size
                        var percentageOffinishedTasks = objective.tasks?.let {
                            finishedtasks?.div(it.size)?.toDouble()
                        }
                        list.add(
                            Objective(
                                comment = objective.comment,
                                badge = objective.badge,
                                deadLine = objective.deadLine,
                                description = objective.description,
                                id = objective.id,
                                isClosed = objective.isClosed,
                                libelle = objective.libelle,
                                note = objective.note,
                                points = objective.points,
                                tasks = objective.tasks,
                                userRec = objective.userRec,
                                userSender = objective.userSender,
                                nbrTasksDone = finishedtasks,
                                nbrTotaltasks = objective.tasks?.size,
                                percentagetasksDone = percentageOffinishedTasks,
                                nom = objective.nom
                            )
                        )
                    }
                    emit(BaseResult.Success(list))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    Timber.tag("error").e(err)

                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("exception").e(exception.message.toString())

                emit(BaseResult.ErrorUnknown())
            }
        }

    }

    override fun getObjectivesForManager(url: String, idUser: String): Flow<BaseResult<ArrayList<Objective>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = objectiveApi.getObjectivesManager(url, idUser)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    var list = ArrayList<Objective>()
                    body.forEach { objective ->
                        var finishedtasks = objective.tasks?.filter {
                            it.done!!
                        }?.size
                        var percentageOffinishedTasks = objective.tasks?.let {
                            if ((it.size) > 0) {
                                finishedtasks?.div(it.size)?.toDouble()
                            } else 0
                        }
                        list.add(
                            Objective(
                                comment = objective.comment,
                                badge = objective.badge,
                                deadLine = objective.deadLine,
                                description = objective.description,
                                id = objective.id,
                                isClosed = objective.isClosed,
                                libelle = objective.libelle,
                                note = objective.note,
                                points = objective.points,
                                tasks = objective.tasks,
                                userRec = objective.userRec,
                                userSender = objective.userSender,
                                nbrTasksDone = finishedtasks,
                                nbrTotaltasks = objective.tasks?.size,
                                percentagetasksDone = percentageOffinishedTasks?.toDouble(),
                                nom = objective.nom

                            )
                        )
                    }
                    emit(BaseResult.Success(list))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    Timber.tag("exception").e(err)

                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("exception").e(exception.message.toString())

                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override fun getObjectivesForCollab(url: String, idUser: String): Flow<BaseResult<ArrayList<Objective>, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = objectiveApi.getObjectiveCollab(url, idUser)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    var list = ArrayList<Objective>()
                    body.forEach { objective ->
                        var finishedtasks = objective.tasks?.filter {
                            it.done!!
                        }?.size
                        var percentageOffinishedTasks = objective.tasks?.let {
                            if ((it.size) > 0) {
                                finishedtasks?.div(it.size)?.toDouble()
                            } else 0
                        }
                        list.add(
                            Objective(
                                comment = objective.comment,
                                badge = objective.badge,
                                deadLine = objective.deadLine,
                                description = objective.description,
                                id = objective.id,
                                isClosed = objective.isClosed,
                                libelle = objective.libelle,
                                note = objective.note,
                                points = objective.points,
                                tasks = objective.tasks,
                                userRec = objective.userRec,
                                userSender = objective.userSender,
                                nbrTasksDone = finishedtasks,
                                nbrTotaltasks = objective.tasks?.size,
                                percentagetasksDone = percentageOffinishedTasks?.toDouble(),
                                nom = objective.nom

                            )
                        )
                    }
                    Timber.tag("success").e("success")
                    emit(BaseResult.Success(list))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    Timber.tag("exception").e(err)

                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("exception").e(exception.message.toString())

                emit(BaseResult.ErrorUnknown())
            }
        }
    }

    override fun updateStatutObjectif(url: String, updateTaskRequest: UpdateStatutObjectifRequest): Flow<BaseResult<Boolean, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = objectiveApi.updateStatutObjectif(url, updateTaskRequest)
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

    override fun addObjectif(url: String, addObjectifRequest: AddObjectifRequest): Flow<BaseResult<String, String>> {
        return flow {
            try {
                Timber.tag("response").e("response")
                val response = objectiveApi.addObjectif(url, addObjectifRequest)
                if (response.isSuccessful) {
                    val body = response.body()!!
                    emit(BaseResult.Success(body))
                } else {
                    val type = object : TypeToken<String>() {}.type
                    val err = Gson().fromJson<String>(
                        response.errorBody()!!.charStream(), type
                    )!!
                    Timber.tag("excption").e(err)
                    emit(BaseResult.ErrorWrongEntry())
                }
            } catch (exception: Exception) {
                Timber.tag("excption").e(exception.message)

                emit(BaseResult.ErrorUnknown())
            }
        }
    }

}