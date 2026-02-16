//
//  GiftShopInteractor.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import Foundation
import Alamofire

class GiftShopInteractor: PresenterToInteractorGiftShopProtocol {
    var presenter: InteractorToPresenterGiftShopProtocol?
        
    func getGiftListAPI() {
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getListGift, method: .get, parameters: nil, encoding: JSONEncoding.default).responseDecodable(of:[Gift].self){[weak self] response in
            if response.response?.statusCode == 200 {
                if let gift = response.value {
                    self?.presenter?.didGetGifts(gift)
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
    
    
    func DemandeGiftAPI(_ giftId: String) {
        var headers = HTTPHeaders()
        headers = ["userId" : SessionManager.shared.connectedUser?.userID ?? ""]
        let parameters : Parameters = [ "userId": SessionManager.shared.connectedUser?.userID ?? "", "giftId": giftId, "quantity": "1"]
        AF.request(ConnectionManager.APIBasePath() + APIURL.DemandeGift, method: .post, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).responseDecodable(of:Bool.self) {[weak self] response in
            if response.response?.statusCode == 200 {
                if response.value != nil {
                    self?.presenter?.getGiftSucceeded()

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
    
    func getUserPointsApi(){
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
     
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.userPoints, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).responseDecodable(of:UserPoints.self) {[weak self] response in
            if response.response?.statusCode == 200 {
                if let userPoints = response.value {
                        self?.presenter?.didGetUserPoints(userPoints)
                        UserDefaults.standard.removeObject(forKey: "UserPoints")
                        SessionManager.shared.saveConnectedUserPoints(userPoints: userPoints)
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
