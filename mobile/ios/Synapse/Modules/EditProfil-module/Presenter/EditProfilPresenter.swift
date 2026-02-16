//
//  EditProfilPresenter.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit


class EditProfilPresenter: ViewToPresenterEditProfilProtocol {
    
    
    var view: PresenterToViewEditProfilProtocol?
    
    var interactor: PresenterToInteractorEditProfilProtocol?
    
    var router: PresenterToRouterEditProfilProtocol?
    
    func userUpdateAPI(_ nom: String, prenom: String, bio: String, photoProfile: UIImage) {
        view?.showLoading()
        interactor?.userUpdateAPI(nom, prenom: prenom, bio: bio, photoProfile: photoProfile)
    }
}

extension EditProfilPresenter: InteractorToPresenterEditProfilProtocol {
    
    func updateSucceeded() {
        view?.hideLoading()
        view?.updateSucceeded()
    }
    
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
}

