//
//  CommentInteractor.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import Foundation
import Alamofire

class CommentInteractor: PresenterToInteractorCommentProtocol {
    var presenter: InteractorToPresenterCommentProtocol?
        
    func addComment(isLike: Bool, comment: String, sender: String, recognition: String,isGoalComment:Bool) {
        
        let parameters : Parameters = !isGoalComment ? [
            "isLike" : isLike,
            "comment" : comment,
            "sender" : sender,
            "recognition" : recognition
        ] :
        [
            "description" : comment,
            "objectfId" : recognition,
            "writerId" : sender,
        ]
        
        let endPoint = isGoalComment ? APIURL.addObjectifComment : APIURL.addComment
        
       
        AF.request(ConnectionManager.APIBasePath() + endPoint, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).responseDecodable(of:Bool.self){[weak self] response in
  
            if response.response?.statusCode == 200 {
                if let value = response.value, value {
                    print(value)
                    NotificationCenter.default.post(name: NSNotification.Name("goalUpdated"), object: nil)
                    
                    isGoalComment ? self?.getGoalBy(id:recognition) : self?.presenter?.addCommentSucceeded(for: nil)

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
    
    func getGoalBy(id:String){
        let parameters : Parameters = [ "Id": id]
        AF.request(ConnectionManager.APIBasePath() + APIURL.getObjectifById, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString), headers: []).responseDecodable(of:Goal.self) { response in
            switch response.result {
            case .success(_):
                if let goal = response.value {
                    self.presenter?.addCommentSucceeded(for: goal)
                } else {
                    self.presenter?.onError()
                }
            case .failure(_):
                self.presenter?.onError()
            }
        }.cURLDescription { curl in
            print(curl)
        }
    }
    
    
}
