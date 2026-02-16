//
//  ManagerGoalsInteractor.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import Foundation
import Alamofire

class ManagerGoalsInteractor: PresenterToInteractorManagerGoalsProtocol {
 
    
    var presenter: InteractorToPresenterManagerGoalsProtocol?
    
    func getGoalsby() {
    
        let parameters : Parameters = [ "Id": SessionManager.shared.connectedUser?.userID ?? ""]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getGoalsByCollab, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: []).response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let goals = try jsonDecoder.decode([Goal].self, from: result)
                       self.presenter?.didRetrieveMyGoals(goals)
     
                    } catch {
                       self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
                
            case .failure(_):
              self.presenter?.onError()
            }
        }.cURLDescription { curl in
            print(curl)
        }
    }

    
    func getGoalsbyManagerId() {
        let parameters : Parameters = [
            "Id" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getGoalsByManager, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: []).response {response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let goals = try jsonDecoder.decode([Goal].self, from: result)
                        //  self.teamGoals = goals
                        self.presenter?.didRetrieveGoals(goals)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
                
            case .failure(_):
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
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getTeam, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).responseDecodable(of:[User].self) {[weak self] response in
            
            if response.response?.statusCode == 200 {
                if let team = response.value {
                    self?.presenter?.didGetTeam(team)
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

