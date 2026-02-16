//
//  LoginInteractor.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import Foundation
import Alamofire

class LoginInteractor: PresenterToInteractorLoginProtocol {
    var presenter: InteractorToPresenterLoginProtocol?
    
    func login(_ email: String, password: String) {
        
        let parameters : Parameters = [
            "email": email,
            "password": password
        ]
        AF.request(ConnectionManager.APIBaseSpatPath() + APIURL.loginURL, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of: AuthModel.self){ [weak self] response in
            if response.response?.statusCode == 200 {
                if let user = response.value {
                    SessionManager.shared.saveConnectedAuthUser(user: user)
                    self?.presenter?.loginSucceeded()
                } else {
                    self?.presenter?.loginFailure(error: StringsLinker.LoginView.convertingToJsonError)
                }
            } else {
                self?.presenter?.loginFailure(error: StringsLinker.LoginView.somethingWentWrongError)
            }
        }.cURLDescription { curl in
            print(curl)
        }
    }
    
}
