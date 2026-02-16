//
//  EditProfilInteractor.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import Foundation
import Alamofire



class EditProfilInteractor: PresenterToInteractorEditProfilProtocol {
    
    var presenter: InteractorToPresenterEditProfilProtocol?
        
    func userUpdateAPI(_ nom: String, prenom: String, bio: String, photoProfile: UIImage ) {
        
        var headers = HTTPHeaders()
        headers = [
                   "Content-Type" : "multipart/form-data",
                   "Accept" : "text/plain"
        ]
        let userID = SessionManager.shared.connectedUser?.userID ?? ""
        let phoneNumber = SessionManager.shared.connectedUser?.phoneNumber ?? ""
        
        let multipartForm = MultipartFormData()
        multipartForm.append(userID.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "UserId")
        
        if let photo = photoProfile.jpegData(compressionQuality: 0.5) {
            multipartForm.append(photo, withName:"PhotoProfile", fileName: "image.jpeg", mimeType: "image/jpeg")
        }
        
        multipartForm.append(nom.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "Nom")
        multipartForm.append(prenom.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "Prenom")
        multipartForm.append(bio.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "Bio")
        multipartForm.append(phoneNumber.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "PhoneNumber")
        
        AF.upload(multipartFormData: multipartForm, to: ConnectionManager.APIBasePath() + APIURL.updateUser, method: .put, headers: headers).responseDecodable(of:User.self) { [weak self] response in
            if response.response?.statusCode == 200 {
                if let user = response.value {
                    SessionManager.shared.saveConnectedUser(user: user)
                    self?.presenter?.updateSucceeded()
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
