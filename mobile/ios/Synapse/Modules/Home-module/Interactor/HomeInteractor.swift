//
//  HomeInteractor.swift
//  Synapse
//
//  Created by macbook on 17/5/2022.
//

import Foundation
import Alamofire

class HomeInteractor: PresenterToInteractorHomeProtocol {
    
    
    var presenter: InteractorToPresenterHomeProtocol?
    
    func getUserPointsApi(){
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
        
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.userPoints, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers, requestModifier: { $0.timeoutInterval = 10 }).validate().responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let userPoints = try? JSONDecoder().decode(UserPoints.self, from: data) {
                        self?.presenter?.didGetUserPoints(userPoints)
                        UserDefaults.standard.removeObject(forKey: "UserPoints")
                        SessionManager.shared.saveConnectedUserPoints(userPoints: userPoints)
                    } else {
                        self?.presenter?.onError()
                    }
                } else {
                    self?.presenter?.onError()
                }
            } else {
                self?.presenter?.onError()
            }
        }.cURLDescription { curl in
            print(curl)
        }
        
        
    }
    
    
    func getNotificationApi(){
        var headers = HTTPHeaders()
        headers = ["Id" : (SessionManager.shared.connectedUser?.userID ?? "")]
        
        let parameters : Parameters = [
            "Id" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getNotification, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers, requestModifier: { $0.timeoutInterval = 10 }).validate().responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let notification = try? JSONDecoder().decode([Notification].self, from: data) {
                        self?.presenter?.didGetNotification(notification)
                    } else {
                        self?.presenter?.onError()
                    }
                } else {
                    self?.presenter?.onError()
                }
            } else {
                self?.presenter?.onError()
            }
        }.cURLDescription { curl in
            print(curl)
        }
        
        
    }
    
    func retrieveReconnaissances() {
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
        
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getAllReconnaissaance, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers, requestModifier: { $0.timeoutInterval = 10 }).validate().response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let feed = try jsonDecoder.decode([Reconnaissance].self, from: result)
                        self.presenter?.didRetrieveFeed(feed)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
                
            case .failure(let error):
                print(error)
                self.presenter?.onError()
            }
        }
    }
    
    
    func getGoalsby() {
        
        let parameters : Parameters = [ "Id": SessionManager.shared.connectedUser?.userID ?? ""]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getGoalsByCollab, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: [], requestModifier: { $0.timeoutInterval = 10 }).validate().response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let goals = try jsonDecoder.decode([Goal].self, from: result)
                        self.presenter?.didRetrieveGoals(goals)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
                
            case .failure(let error):
                self.presenter?.onError()
            }
        }
    }
    
    func getUserById() {
        
        let parameters : Parameters = [ "UserId": SessionManager.shared.connectedUser?.userID ?? ""]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getUserByID, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: [], requestModifier: { $0.timeoutInterval = 10 }).validate().response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let user = try jsonDecoder.decode(User.self, from: result)
                        SessionManager.shared.saveConnectedUser(user: user)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
                
            case .failure(let error):
                self.presenter?.onError()
            }
        }
    }
    func getAllUsers() {
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getAllUsers, method: .get, parameters: nil, encoding: URLEncoding(destination: .queryString), headers: [], requestModifier: { $0.timeoutInterval = 10 }).validate().response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let users = try jsonDecoder.decode([User].self, from: result)
                        self.presenter?.didRetrieveUsers(users)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
            case .failure(let error):
                self.presenter?.onError()
            }
        }
    }
    

    func getTeamApi(){
        var headers = HTTPHeaders()
        headers = ["Id" : (SessionManager.shared.connectedUser?.userID ?? "")]
        
        let parameters : Parameters = [
            "Id" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getTeam, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers, requestModifier: { $0.timeoutInterval = 10 }).validate().responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let team = try? JSONDecoder().decode([User].self, from: data) {
                        self?.presenter?.didGetTeam(team)
                    } else {
                        self?.presenter?.onError()
                    }
                } else {
                    self?.presenter?.onError()
                }
            } else {
                self?.presenter?.onError()
            }
        }.cURLDescription { curl in
            print(curl)
        }
    }
    
   
}
