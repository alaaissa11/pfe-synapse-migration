//
//  LeadbordEntities.swift
//  Synapse
//
//  Created by macbook on 13/6/2022.
//

import Foundation


struct TopGenerous : Codable {
    let user : TopUser?
    let numberPoint : Int?
}

struct TopAppreciated : Codable {
    let user : TopUser?
    let numberPoint : Int?
}

struct TopUser : Codable {
    let userId : String?
    let nom : String?
    let prenom : String?
    let photoProfile : String?
    let date : String?
      
    
}
