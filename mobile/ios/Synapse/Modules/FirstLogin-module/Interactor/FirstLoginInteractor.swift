//
//  FirstLoginInteractor.swift
//  Synapse
//
//  Created by macbook on 3/7/2022.
//

import Foundation
import Alamofire

class FirstLoginInteractor: PresenterToInteractorFirstLoginProtocol {
    var presenter: InteractorToPresenterFirstLoginProtocol?
    
    func resetPwdApi(emailUser: String, genCode: String, newPassword: String, defaultPassword: Bool) {
        let parameters : Parameters = [
            "emailUser": emailUser,
            "genCode": genCode,
            "newPassword": newPassword,
            "defaultPassword": defaultPassword
        ]
        AF.request(ConnectionManager.APIBaseSpatPath() + APIURL.resetPwd, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of:Bool.self) {[weak self] response in
            
            if response.response?.statusCode == 200 {
                if response.value != nil {
                    self?.presenter?.resetPwdSucceeded()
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
