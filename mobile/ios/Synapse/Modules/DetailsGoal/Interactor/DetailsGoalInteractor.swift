//
//  DetailsGoalInteractor.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//
import Foundation
import Alamofire

class DetailsGoalInteractor: PresenterToInteractorDetailsGoalProtocol {
    var presenter: InteractorToPresenterDetailsGoalProtocol?
    
    func UpdateTasks(list: [UpdateTask]) {
        let params = UpdateListTask(list: list)
        AF.request(ConnectionManager.APIBasePath() + APIURL.updateTasks, method: .put, parameters: params, encoder: JSONParameterEncoder.default, headers: []).responseDecodable(of:Bool.self){[weak self] response in
            
            if response.response?.statusCode == 200 {
                NotificationCenter.default.post(name: NSNotification.Name("MyGoals"), object: nil)
                self?.presenter?.updateTasksSucceeded()
            } else {
                self?.presenter?.onError()
            }
        }.cURLDescription { curl in
            print(curl)
        }
    }
    
    func getGoalBy(id:String){
        let parameters : Parameters = [ "Id": id]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getObjectifById, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: []).responseDecodable(of:Goal.self) { response in
            switch response.result {
            case .success(_):
                if let goal = response.value {
                    self.presenter?.updateGoal(goal: goal)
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
    
    func updateGoal(id: String, recompense: Bool) {
        let parameters : Parameters =
        [ "id": id,
          "isClosed": true,
          "recompense": recompense
        ]
                
        AF.request(ConnectionManager.APIBasePath() + APIURL.updateGoal, method: .put, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of:Bool.self) {[weak self] response in
            
            if response.response?.statusCode == 200 {
                if response.value != nil {
                    self?.presenter?.updateGoalSucceeded()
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

