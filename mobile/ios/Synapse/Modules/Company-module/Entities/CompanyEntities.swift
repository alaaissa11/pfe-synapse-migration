//
//  CompanyEntities.swift
//  Synapse
//
//  Created by macbook on 28/7/2022.
//

import Foundation

struct Company: Codable {
    let organizationId : String?
    let name : String?
    let nameSpace : String?
    let logo : String?
    let url : String?
    let urlBackend : String?
    let tenantUserId : String?
    let user : User?
    let token : String?
}
