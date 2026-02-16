//
//  ProfilRecognitionProtocols.swift
//  Synapse
//
//  Created by macbook on 5/7/2022.
//

import Foundation
import UIKit


protocol ViewToPresenterProfilRecognitionProtocol: AnyObject {
    var view: PresenterToViewProfilRecognitionProtocol? { get set }
    var interactor: PresenterToInteractorProfilRecognitionProtocol? { get set }
    var router: PresenterToRouterProfilRecognitionProtocol? { get set }
    var collab : User? { get set }
    func getCollab() -> User?
    func viewDidLoad(id: String)
    var numberOfItems : Int {get}
    func item(at index: Int) -> Badge
    func getAllItems() -> [Badge]

}

protocol PresenterToViewProfilRecognitionProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorProfilRecognitionProtocol: AnyObject {
    var presenter: InteractorToPresenterProfilRecognitionProtocol? {get set}
    func getListBadgesApi(id: String)

}

protocol InteractorToPresenterProfilRecognitionProtocol: AnyObject {
    func didGetUserBadges(_ userBadges: [Badge])
    func onError()
}

protocol PresenterToRouterProfilRecognitionProtocol: AnyObject {
    static func createProfilRecognitionModule(with collab: User) -> UIViewController
 

}

