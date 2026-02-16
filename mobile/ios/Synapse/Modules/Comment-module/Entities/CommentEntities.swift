//
//  CommentEntities.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import Foundation

struct Comment : Codable {
    let isLike : Bool?
    let comment : String?
    let sender : SenderComment?
    let recepiant : RecepiantComment?
    let recognition : Recognition?
}

struct SenderComment : Codable {
    let id : String?
    let fullName : String?
}

struct RecepiantComment : Codable {
    let id : String?
    let fullName : String?
}

struct Recognition : Codable {
    let senderFullName : String?
    let recognitonId : String?
}


