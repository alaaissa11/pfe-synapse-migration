//
//  HistoryInteractor.swift
//  Synapse
//
//  Created by macbook on 6/6/2022.
//

import Foundation
import Alamofire


class HistoryInteractor: PresenterToInteractorHistoryProtocol {
    var presenter: InteractorToPresenterHistoryProtocol?
    
    func getHistoryPointsApi(){
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
        
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getHistoryPoints, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let historyPoints = try? JSONDecoder().decode([HistoryPoints].self, from: data) {
                        self?.presenter?.didGetHistoryPoints(historyPoints)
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
    
    
    
    func getHistoryGiftsApi(){
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
        
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getHistoryGifts, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).responseJSON {[weak self] response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let historyGifts = try? JSONDecoder().decode([HistoryGifts].self, from: data) {
                        self?.presenter?.didGetHistoryGifts(historyGifts)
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
