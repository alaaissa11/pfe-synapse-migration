//
//  ProfilProtocols.swift
//  Synapse
//
//  Created by macbook on 16/5/2022.
//

import UIKit

protocol ViewToPresenterProfilProtocol: AnyObject {
    var view: PresenterToViewProfilProtocol? { get set }
    var interactor: PresenterToInteractorProfilProtocol? { get set }
    var router: PresenterToRouterProfilProtocol? { get set }
    func showEditProfilView()
    func showGiftShopView()
    func viewDidLoad()
    
    var numberOfItems : Int {get}
    func item(at index: Int) -> Badge
    func getAllItems() -> [Badge]


}

protocol PresenterToViewProfilProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorProfilProtocol: AnyObject {
    var presenter: InteractorToPresenterProfilProtocol? {get set}
    func getListBadgesApi()

}

protocol InteractorToPresenterProfilProtocol: AnyObject {
    func didGetUserBadges(_ userBadges: [Badge])
    func onError()
}

protocol PresenterToRouterProfilProtocol: AnyObject {
    static func createProfilModule() -> UIViewController
    func pushEditProfilScreen(from view: PresenterToViewProfilProtocol)
    func pushGiftShopScreen(from view: PresenterToViewProfilProtocol)

}
