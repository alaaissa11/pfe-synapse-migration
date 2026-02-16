//
//  FirstLoginEntities.swift
//  Synapse
//
//  Created by macbook on 4/7/2022.
//

import Foundation

struct ResetPassword: Codable {
    var emailUser: String?
    var genCode: String?
    var defaultPassword : Bool?
    
    enum CodingKeys: String, CodingKey {
        case emailUser = "emailUser"
        case genCode, defaultPassword
    }
}
