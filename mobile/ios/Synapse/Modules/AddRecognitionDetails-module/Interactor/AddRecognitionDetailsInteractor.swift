//
//  AddRecognitionDetailsInteractor.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import Foundation
import UIKit
import Alamofire


class AddRecognitionDetailsInteractor: PresenterToInteractorAddRecognitionDetailsProtocol {
    var presenter: InteractorToPresenterAddRecognitionDetailsProtocol?
    
    func addRecognition(with files: [UIImage],recognitionToAdd : AddRecogModel?) {
        guard let userId = SessionManager.shared.connectedUser?.userID else {return}
        let url = ConnectionManager.APIBasePath() + APIURL.addRecognition
        let selectedUsersId = recognitionToAdd?.selectedUsers.compactMap({ user in
            return user.userID
        })
        AF.upload(multipartFormData: { multipart in
            for file in files {
                multipart.append(file.jpegData(compressionQuality: 0.5) ?? Data(), withName:"files", fileName: "\(Date().timeIntervalSince1970).jpg", mimeType: "image/jpg")
            }
            
            multipart.append(userId.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "senderId")
            multipart.append((recognitionToAdd?.selectedType?.id ?? "").data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "recognitionTypeId")
            multipart.append("\(recognitionToAdd?.points ?? 0)".data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "points")
            multipart.append((recognitionToAdd?.comment ?? "").data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "comment")
            multipart.append("\(recognitionToAdd?.isVisible ?? false)".data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "visible")
            if let users = selectedUsersId {
                for user in users {
                    multipart.append(user.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "recepiantUsers")
                }
            }
        }, to: url, method: .post).response { [weak self] response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let id = try jsonDecoder.decode([String].self, from: result)
                        print(id)
                        self?.presenter?.addRecognitionSucceeded()
                    } catch {
                        print(error)
                        self?.presenter?.onError()
                    }
                } else {
                    print("error")
                    self?.presenter?.onError()
                }
                
            case .failure(let error):
                print(error)
                self?.presenter?.onError()
            }
        }
    }
    
    func getReconnaissanceTypes() {
        let url = ConnectionManager.APIBasePath() + APIURL.getAllRecognitionType
        
        AF.request(url, method: .get, parameters: nil, encoding: URLEncoding(destination: .queryString), headers: []).response {[weak self] response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let types = try jsonDecoder.decode([RecognitionType].self, from: result)
                        self?.presenter?.didRetrieveTypes(types)
                    } catch {
                        self?.presenter?.onError()
                    }
                } else {
                    self?.presenter?.onError()
                }
                
            case .failure(_):
                self?.presenter?.onError()
            }
        }
    }
}
