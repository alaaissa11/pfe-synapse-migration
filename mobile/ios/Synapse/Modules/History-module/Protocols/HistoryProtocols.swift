//
//  HistoryProtocols.swift
//  Synapse
//
//  Created by macbook on 6/6/2022.
//

import UIKit

protocol ViewToPresenterHistoryProtocol: AnyObject {
    var view: PresenterToViewHistoryProtocol? { get set }
    var interactor: PresenterToInteractorHistoryProtocol? { get set }
    var router: PresenterToRouterHistoryProtocol? { get set }
    
    func viewDidLoad()
    
    var numberOfItems : Int {get}
    func itemHistoryPoints(at index: Int) -> HistoryPoints
    func getAllItemsHistoryPoints() -> [HistoryPoints]
    func getFilterItemsHistoryPoints(type: HistoryType)
    func getFilterItemsHistoryPointPeriod(period: HistoryPeriod)

    func getFilterItemsHistoryGift(period: HistoryPeriod)
    var numberOfItemsGift : Int {get}
    func itemHistoryGifts(at index: Int) -> HistoryGifts
    func getAllItemsHistoryGifts() -> [HistoryGifts]
    
}

protocol PresenterToViewHistoryProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorHistoryProtocol: AnyObject {
    var presenter: InteractorToPresenterHistoryProtocol? {get set}
    func getHistoryPointsApi()
    func getHistoryGiftsApi()

}

protocol InteractorToPresenterHistoryProtocol: AnyObject {
    func didGetHistoryPoints(_ historyPoints : [HistoryPoints])
    func didGetHistoryGifts(_ historyGifts : [HistoryGifts])
    func onError()
}

protocol PresenterToRouterHistoryProtocol: AnyObject {
    static func createHistoryModule() -> UIViewController
    
    
    
    
}
