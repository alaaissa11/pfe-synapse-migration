//
//  HomeEntities.swift
//  Synapse
//
//  Created by macbook on 14/6/2022.
//

import Foundation

struct UserPoints : Codable {
    let id : String?
    let userId : String?
    let collectedPointsSum : Int?
    let giftedPointsSum : Int?
    let collectedPoints : [String]?
    let giftedPoints : [String]?
    let user : String?
    let createdDate : String?
    let createdBy : String?
    let createdById : String?
    let modifiedDate : String?
    let modifiedBy : String?
    let modifiedById : String?
}


struct Notification : Codable {
    let id : String?
    let type : String?
    let description : String?
    let seen : Bool?
    let date : String?
}
