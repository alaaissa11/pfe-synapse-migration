//
//  DetailsGoalEntities.swift
//  Synapse
//
//  Created by macbook on 30/6/2022.
//

import Foundation

struct UpdateListTask: Codable {
    var list = [UpdateTask]()
    
    init(list: [UpdateTask]) {
        self.list = list
    }
}

struct UpdateTask: Codable {
    let idTask : String?
    let idObjectif : String?
    let statut : Bool?
}
