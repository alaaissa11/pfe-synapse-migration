//
//  ProfilRecognitionInteractor.swift
//  Synapse
//
//  Created by macbook on 5/7/2022.
//

import Foundation
import Alamofire

class ProfilRecognitionInteractor: PresenterToInteractorProfilRecognitionProtocol {

    
    var presenter: InteractorToPresenterProfilRecognitionProtocol?
    
    func getListBadgesApi(id: String){
        var headers = HTTPHeaders()
        headers = ["id" : id]
     
        let parameters : Parameters = [
            "id" : id,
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
