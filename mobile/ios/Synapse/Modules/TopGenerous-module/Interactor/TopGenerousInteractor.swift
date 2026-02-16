//
//  TopGenerousInteractor.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import Foundation
import Alamofire

class TopGenerousInteractor: PresenterToInteractorTopGenerousProtocol {
    var presenter: InteractorToPresenterTopGenerousProtocol?
        
    func getTopGenerousListAPI(_ month: Int, year: Int) {
        
        let parameters : Parameters = [
            "Month" : month,
            "Year" : year
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.topGenerous, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString)).responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let topGenerous = try? JSONDecoder().decode([TopGenerous].self, from: data) {
                        self?.presenter?.didGetTopGenerous(topGenerous)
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
