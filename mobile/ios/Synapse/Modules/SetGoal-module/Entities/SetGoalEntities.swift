//
//  SetGoalEntities.swift
//  Synapse
//
//  Created by macbook on 23/6/2022.
//

import Foundation

struct Skill : Codable {
    let id : String?
    let icon : String?
    let description : String?
    let titre : String?
    let tasks : [Task]?
}

struct Goal: Codable {
    let id : String?
    let description : String?
    let nom : String?
    let note : String?
    let points : String?
    let comment : String?
    let deadLine : String?
    let libelle : String?
    let badge : String?
    let isClosed : Bool?
    let userSender : GoalUser?
    let userRec : GoalUser?
    let tasks : [Task]?
    let listComment : [GoalComment]?
}

struct GoalComment : Codable {
    let userName,description,pic,date : String
}

struct Task: Codable{
    let id : String?
    let description : String?
    let points : String?
    let done : Bool?
}

struct SetGoal : Codable {
    let userSenderId : String?
    let note : String?
    let nom : String?
    let points : String?
    let comment : String?
    let deadLine : String?
    let badge : Bool?
    let isClosed : Bool?
    let userId : String?
    let taskIds : [String]?
}
