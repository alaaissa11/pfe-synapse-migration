//
//  LeadboardInteractor.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import Foundation
import Alamofire


class LeadboardInteractor: PresenterToInteractorLeadboardProtocol {
    
    
    var presenter: InteractorToPresenterLeadboardProtocol?
    
    
    func getTopAppreciatedListAPI(_ month: Int, year: Int) {
        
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
                        print(topGenerous)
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
