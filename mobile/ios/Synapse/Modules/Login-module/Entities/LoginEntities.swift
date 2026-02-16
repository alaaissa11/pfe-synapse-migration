//
//  LoginEntities.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 19/5/2022.
//

import Foundation


struct LoginModel {
    let email: String?
    let password: String?
}

struct ForgetPasswordModel {
    let email: String?
}

struct ResetPasswordModel {
    let emailUser: String?
    let genCode: String?
    let newPassword: String?
}


// MARK: - UserModel
struct UserModel: Codable {
    let token: String?
    let firstLogin: Bool?
    let user: User?
    
    init(token: String,firstLogin: Bool, user: User) {
        self.token = token
        self.firstLogin = firstLogin
        self.user = user
    }
}
// MARK: - AuthModel

struct AuthModel : Codable {
    let userModel : UserModel?
    let listCompany : [Company]?
}

// MARK: - User
struct User: Codable {
    var userID, nom, prenom, email: String?
    var bio: String?
    var phoneNumber : String?
    var photoProfile: String?
    var function : Function?
    
    enum CodingKeys: String, CodingKey {
        case userID = "userId"
        case nom, prenom, email, phoneNumber, function, bio, photoProfile
    }
}


struct GoalUser: Codable {
    let id, nom, prenom, function, department: String?
}

struct Function : Codable {
    let id : String?
    let description : String?
    let responsabilityLevel : Int?
    let department : Department?
}

struct Department : Codable {
    let id : String?
    let code : String?
    let libelle : String?
}
