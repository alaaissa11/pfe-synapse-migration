//
//  SessionManager.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 25/2/2022.
//

import Foundation
import SimpleKeychain
import Auth0
import FirebaseMessaging

class SessionManager {
    
    static let shared = SessionManager()
    
    let keychain = A0SimpleKeychain(service: KeyChainConstants.auth0)

    var idToken: String? {
        return self.keychain.string(forKey: KeyChainConstants.idToken)
    }
    var accessToken: String? {
        return self.keychain.string(forKey: KeyChainConstants.accessToken)
    }
    
    var typeToken: String? {
        return self.keychain.string(forKey: KeyChainConstants.tokenType)
    }
    
    var refreshToken: String? {
        return self.keychain.string(forKey: KeyChainConstants.refreshToken)
    }
    
    var connectedDate: String? {
        return self.keychain.string(forKey: KeyChainConstants.connectedDate)
    }
    
    var selectedCompany: Company? {
        if let selectedCompany = UserDefaults.standard.object(forKey: "Company") {
              let emp = try? JSONDecoder().decode(Company.self, from: selectedCompany as! Data)
              return emp!
          } else {
              return nil
          }
    }
    var connectedUser: User? {
      if let connectedUser = UserDefaults.standard.object(forKey: "User") {
            let emp = try? JSONDecoder().decode(User.self, from: connectedUser as! Data)
            return emp!
        } else {
            return nil
        }
    }
    var connectedAuthUser: AuthModel? {
      if let connectedAuthUser = UserDefaults.standard.object(forKey: "AuthModel") {
            let emp = try? JSONDecoder().decode(AuthModel.self, from: connectedAuthUser as! Data)
            return emp!
        } else {
            return nil
        }
    }
    var connectedUserPoint: UserPoints? {
        if let connectedUserPoint = UserDefaults.standard.object(forKey: "UserPoints") {
              let pts = try? JSONDecoder().decode(UserPoints.self, from: connectedUserPoint as! Data)
              return pts!
          } else {
              return nil
          }
      }
    
    
    var notificationOff: Settings? {
        if let notificationOff = UserDefaults.standard.object(forKey: "Settings") {
              let notif = try? JSONDecoder().decode(Settings.self, from: notificationOff as! Data)
              return notif!
          } else {
              return nil
          }
      }
    
    private init () { }

    func storeToken(_ accessToken: String) {
        self.keychain.setString(accessToken, forKey: KeyChainConstants.accessToken)
        
    }
    func saveConnectedDate(){
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.YYYY"
        let result = formatter.string(from: date)
        self.keychain.setString(result, forKey: KeyChainConstants.connectedDate)
    }
    func saveSelectedCompany(company: Company){
        let encodeData = try? JSONEncoder().encode(company)
        UserDefaults.standard.setValue(encodeData, forKey: "Company")
    }
    func logout() {
        self.keychain.clearAll()
        UserDefaults.standard.removeObject(forKey: "User")
        UserDefaults.standard.removeObject(forKey: "AuthModel")
        UserDefaults.standard.removeObject(forKey: "UserPoints")
        UserDefaults.standard.removeObject(forKey: "Company")
        UserDefaults.standard.removeObject(forKey: "Goal")

    }
    
    func saveConnectedUser(user: User) {
        let encodeData = try? JSONEncoder().encode(user)
        UserDefaults.standard.setValue(encodeData, forKey: "User")
        if let lastUserIdConnected = UserDefaults.standard.string(forKey: "UserID") {
            if user.userID != lastUserIdConnected {
                UserDefaults.standard.set(user.userID, forKey: "UserID")
                Messaging.messaging().subscribe(toTopic: user.userID ?? "") { error in
                    print(error)
                }
                Messaging.messaging().unsubscribe(fromTopic: lastUserIdConnected)
            }
        } else {
            UserDefaults.standard.set(user.userID, forKey: "UserID")
            Messaging.messaging().subscribe(toTopic: user.userID ?? "") { error in
                print(error)
            }
        }
   }
    func saveConnectedAuthUser(user: AuthModel) {
        let encodeData = try? JSONEncoder().encode(user)
        UserDefaults.standard.setValue(encodeData, forKey: "AuthModel")
   }
    func saveConnectedUserPoints(userPoints: UserPoints) {
        let encodeData = try? JSONEncoder().encode(userPoints)
        UserDefaults.standard.setValue(encodeData, forKey: "UserPoints")
   }
 
    func saveNotificationOff(notif: Settings) {
        let encodeData = try? JSONEncoder().encode(notif)
        UserDefaults.standard.setValue(encodeData, forKey: "Settings")
   }
}
