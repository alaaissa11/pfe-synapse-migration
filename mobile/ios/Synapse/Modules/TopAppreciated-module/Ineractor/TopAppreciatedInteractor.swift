//
//  TopAppreciatedInteractor.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import Foundation
import Alamofire

class TopAppreciatedInteractor: PresenterToInteractorTopAppreciatedProtocol {
   
    
    var presenter: InteractorToPresenterTopAppreciatedProtocol?
        
    func getTopAppreciatedListFiltredAPI(_ month: Int, year: Int) {
        
        let parameters : Parameters = [
            "Month" : month,
            "Year" : year
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.topAppreciated, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString)).responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let topAppreciated = try? JSONDecoder().decode([TopAppreciated].self, from: data) {
                       self?.presenter?.didGetTopAppreciated(topAppreciated)
                        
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
