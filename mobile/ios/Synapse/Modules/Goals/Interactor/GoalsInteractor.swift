//
//  GoalsInteractor.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import Foundation
import Alamofire

class GoalsInteractor: PresenterToInteractorGoalsProtocol {
    var presenter: InteractorToPresenterGoalsProtocol?
        
    func getGoalsby() {
        let parameters : Parameters = [ "Id": SessionManager.shared.connectedUser?.userID ?? ""]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getGoalsByCollab, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: []).responseDecodable(of:[Goal].self) { response in
            switch response.result {
            case .success(_):
                if let goals = response.value {
                    self.presenter?.didRetrieveGoals(goals)
                } else {
                    self.presenter?.onError()
                }
            case .failure(_):
              self.presenter?.onError()
            }
        }
    }
}
