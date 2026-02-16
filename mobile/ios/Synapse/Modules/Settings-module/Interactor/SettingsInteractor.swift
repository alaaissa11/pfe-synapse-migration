//
//  SettingsInteractor.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import Foundation
import Alamofire

class SettingsInteractor: PresenterToInteractorSettingsProtocol {
    var presenter: InteractorToPresenterSettingsProtocol?
    
    func updateStatutUser(startMute: String, endMute: String) {
        let parameters : Parameters =
        [ "userId": SessionManager.shared.connectedUser?.userID ?? "",
          "startMute": startMute,
          "endMute": endMute
        ]
        AF.request(ConnectionManager.APIBasePath() + APIURL.updateStatutUser, method: .put, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of:Bool.self) {[weak self] response in
            
            if response.response?.statusCode == 200 {
                if response.value != nil {
                    self?.presenter?.updateStatutUserSucceeded()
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
