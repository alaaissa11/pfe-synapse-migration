//
//  GiftShopEntities.swift
//  Synapse
//
//  Created by macbook on 14/6/2022.
//

import Foundation


struct Gift : Codable {
    let id : String?
    let libelle : String?
    let icon : String?
    let point : Int?
    let deadline : String?
    let quantity : String?
}
