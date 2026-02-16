//
//  RecoverPwdInteractor.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 23/5/2022.
//

import Foundation
import Alamofire

class RecoverPwdInteractor: PresenterToInteractorRecoverPasswordProtocol {
    var presenter: InteractorToPresenterRecoverPasswordProtocol?
    
    func fogotPassword(with email: String) {
        let parameters : Parameters = [
            "email": email
        ]
        AF.request(ConnectionManager.APIBaseSpatPath() + APIURL.forgotPwdURL, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of:Int.self) {[weak self] response in
            if response.response?.statusCode == 200 {
                if let code = response.value {
                    self?.presenter?.generateCode(code)
                    self?.presenter?.forgotPasswordSucceded()
                } else {
                    self?.presenter?.forgotPasswordFailure(error: "")
                }
            } else {
                self?.presenter?.forgotPasswordFailure(error: "")
            }
        }.cURLDescription { curl in
            print(curl)
        }
    }
}
