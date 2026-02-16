//
//  ProfilInteractor.swift
//  Synapse
//
//  Created by macbook on 16/5/2022.
//

import Foundation
import Alamofire


class ProfilInteractor: PresenterToInteractorProfilProtocol {
 
    var presenter: InteractorToPresenterProfilProtocol?
        
    
    func getListBadgesApi(){
        var headers = HTTPHeaders()
        headers = ["id" : (SessionManager.shared.connectedUser?.userID ?? "")]
     
        let parameters : Parameters = [
            "id" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getListBadges, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let userBadges = try? JSONDecoder().decode([Badge].self, from: data) {
                        self?.presenter?.didGetUserBadges(userBadges)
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
