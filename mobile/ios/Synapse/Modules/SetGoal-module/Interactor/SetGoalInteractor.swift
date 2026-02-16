//
//  SetGoalInteractor.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import Foundation
import Alamofire

class SetGoalInteractor: PresenterToInteractorSetGoalProtocol {
    
    
    var presenter: InteractorToPresenterSetGoalProtocol?
    
    func setGoal(userSenderId: String, note: String, nom: String, points: String, comment: String, deadLine: String, badge: Bool, isClosed: Bool, userId: String, taskIds: [String]) {
        let parameters : Parameters = [
            "userSenderId" : userSenderId,
            "note" : note,
            "nom" : nom,
            "points" : points,
            "comment" : comment,
            "deadLine" : deadLine,
            "badge" : badge,
            "isClosed" : isClosed,
            "userId" : userId,
            "taskIds": taskIds
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.setGoal, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of:String.self){[weak self] response in
            
            if response.response?.statusCode == 200 {
                if response.value != nil{
                    self?.presenter?.addGoalSucceeded()
                }else {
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
