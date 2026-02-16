//
//  HistoryEntities.swift
//  Synapse
//
//  Created by macbook on 15/6/2022.
//

import Foundation


struct HistoryPoints : Codable {
    let collaborateur : Collaborateur?
    let isReceveid : Bool?
    let pointsNumber : String?
    let createdDate : String?
    
}
struct Collaborateur : Codable {
    let userId : String?
    let nom : String?
    let prenom : String?
    let pathPhoto : String?
    
}

struct HistoryGifts : Codable {
    let idHistorique : String?
    let gift : String?
    let quantity : String?
    let dateValidation : String?
    let nbrePoints : Int?
}
