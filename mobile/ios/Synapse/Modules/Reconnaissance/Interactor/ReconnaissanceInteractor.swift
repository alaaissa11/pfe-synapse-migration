//
//  ReconnaissanceInteractor.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//


import Foundation
import Alamofire

class ReconnaissanceInteractor: PresenterToInteractorReconnaissanceProtocol {
 
    var presenter: InteractorToPresenterReconnaissanceProtocol?
        
    func addLike(isLike: Bool, comment: String, sender: String, recognition: String) {
        
        let parameters : Parameters = [
            "isLike" : isLike,
            "comment": comment,
            "sender" : sender,
            "recognition" : recognition
        ]
       
        AF.request(ConnectionManager.APIBasePath() + APIURL.addComment, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseJSON {[weak self] response in
  
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let commentId = try? JSONDecoder().decode(Bool.self, from: data) {
                        self?.presenter?.addLikeSucceeded()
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
    
    
    func retrieveReconnaissances() {
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
     
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getAllReconnaissaance, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: headers).response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let feed = try jsonDecoder.decode([Reconnaissance].self, from: result)
                        self.presenter?.didRetrieveFeed(feed)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
                
            case .failure(let error):
                print(error)
                self.presenter?.onError()
            }
        }
    }
    
    func getAllUsers() {
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.getAllUsers, method: .get, parameters: nil, encoding: URLEncoding(destination: .queryString), headers: []).response { response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let users = try jsonDecoder.decode([User].self, from: result)
                        self.presenter?.didRetrieveUsers(users)
                    } catch {
                        self.presenter?.onError()
                    }
                } else {
                    self.presenter?.onError()
                }
            case .failure(_):
                self.presenter?.onError()
            }
        }
    }
    
    
}
