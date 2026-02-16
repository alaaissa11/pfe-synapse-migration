//
//  AddRecognitionInteractor.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import Foundation
import Alamofire


class AddRecognitionInteractor: PresenterToInteractorAddRecognitionProtocol {
    var presenter: InteractorToPresenterAddRecognitionProtocol?
    
    func getAllSkillApi(){
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getAllSkill, method: .get, parameters: nil, encoding: JSONEncoding.default).responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let skill = try? JSONDecoder().decode([Skill].self, from: data) {
                        self?.presenter?.didGetSkill(skill)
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
    
    func getListRecentlyRecognized() {
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getRecentlyRecognized, method: .get, parameters: nil, encoding: URLEncoding(destination: .queryString), headers: []).response {[weak self] response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let users = try jsonDecoder.decode([User].self, from: result)
                        self?.presenter?.didRetrieverecentlyRecognized(users)
                    } catch {
                        self?.presenter?.onError()
                    }
                } else {
                    self?.presenter?.onError()
                }
            case .failure(let error):
                self?.presenter?.onError()
            }
        }
    }
    
}
