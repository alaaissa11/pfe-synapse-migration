//
//  EditProfilProtocols.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

protocol ViewToPresenterEditProfilProtocol: AnyObject {
    var view: PresenterToViewEditProfilProtocol? { get set }
    var interactor: PresenterToInteractorEditProfilProtocol? { get set }
    var router: PresenterToRouterEditProfilProtocol? { get set }
    func userUpdateAPI(_ nom: String, prenom: String, bio: String, photoProfile: UIImage)
}

protocol PresenterToViewEditProfilProtocol: AnyObject {
    func updateSucceeded()
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorEditProfilProtocol: AnyObject {
    var presenter: InteractorToPresenterEditProfilProtocol? {get set}
    func userUpdateAPI(_ nom: String, prenom: String, bio: String, photoProfile: UIImage)
}

protocol InteractorToPresenterEditProfilProtocol: AnyObject {
    func updateSucceeded()
    func onError()
}

protocol PresenterToRouterEditProfilProtocol: AnyObject {
    static func createEditProfilModule() -> UIViewController
}
