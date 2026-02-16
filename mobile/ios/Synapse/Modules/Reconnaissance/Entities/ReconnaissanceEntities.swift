//
//  ReconnaissanceEntities.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import Foundation

struct Reconnaissance : Codable {
    let id : String?
    let code : String?
    let pointNumber : Int?
    let message : String?
    let dateCreation : String?
    let sender : Sender?
    let recepiants : [Recepiant]?
    let recognitionType : RecognitionType?
    let urlFiles : [String]?
    let userLikes : [String]?
    let comments : [Comments]?
    let userLikesInfo : [Recepiant]?

}

struct Sender : Codable {
    let userId : String?
    let nom : String?
    let prenom : String?
    let urlPhotoProfile : String?
}

struct Recepiant : Codable {
    let userId : String?
    let nom : String?
    let prenom : String?
    let urlPhotoProfile : String?
    let function : String?
}

struct Comments : Codable {
    let code : String?
    let libelle : String?
    let comment : String?
    let date: String?
    let writerId: String?
    let nom: String?
    let prenom: String?
    let pictureUrl: String?
}

struct RecognitionType : Codable {
    let id : String?
    let code : String?
    let libelle : String?
    let iconPath : String?
    let url : String?
}

