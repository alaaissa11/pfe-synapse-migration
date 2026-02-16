//
//  GiftShopProtocols.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit

protocol ViewToPresenterGiftShopProtocol: AnyObject {
    var view: PresenterToViewGiftShopProtocol? { get set }
    var interactor: PresenterToInteractorGiftShopProtocol? { get set }
    var router: PresenterToRouterGiftShopProtocol? { get set }

    func viewDidload()
    func viewDidloadPoint()

    var numberOfItems : Int {get}
    func item(at index: Int) -> Gift
    func getAllItems() -> [Gift]
    func DemandeGiftAPI(_ giftId: String)
    func getUserPoints() -> UserPoints?
}

protocol PresenterToViewGiftShopProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
    func getGiftSucceeded()
}

protocol PresenterToInteractorGiftShopProtocol: AnyObject {
    var presenter: InteractorToPresenterGiftShopProtocol? {get set}
    func getGiftListAPI()
    func DemandeGiftAPI(_ giftId: String)
    func getUserPointsApi()
}

protocol InteractorToPresenterGiftShopProtocol: AnyObject {
    func didGetGifts(_ gift : [Gift])
    func didGetUserPoints(_ userPoints : UserPoints)
    func onError()
    func getGiftSucceeded()
}

protocol PresenterToRouterGiftShopProtocol: AnyObject {
    static func createGiftShopModule() -> UIViewController
}
