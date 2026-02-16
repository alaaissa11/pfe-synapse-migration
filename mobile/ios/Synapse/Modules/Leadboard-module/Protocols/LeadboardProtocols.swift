//
//  LeadboardProtocols.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

protocol ViewToPresenterLeadboardProtocol: AnyObject {
    var view: PresenterToViewLeadboardProtocol? { get set }
    var interactor: PresenterToInteractorLeadboardProtocol? { get set }
    var router: PresenterToRouterLeadboardProtocol? { get set }
    func showTopGenerouslView()
    func showTopAppreciatedlView()
    
    func getTopGenerousListAPI(_ month: Int, year: Int)
    var numberOfItems : Int {get}
    func item(at index: Int) -> TopGenerous
    func getAllItems() -> [TopGenerous]
    
    func getTopAppreciatedListAPI(_ month: Int, year: Int)
    var numberOfItemsTopAppreciated : Int {get}
    func itemTopAppreciated(at index: Int) -> TopAppreciated
    func getAllItemsTopAppreciated() -> [TopAppreciated]
}

protocol PresenterToViewLeadboardProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
    
}

protocol PresenterToInteractorLeadboardProtocol: AnyObject {
    var presenter: InteractorToPresenterLeadboardProtocol? {get set}
    func getTopGenerousListAPI(_ month: Int, year: Int)
    func getTopAppreciatedListAPI(_ month: Int, year: Int)

}

protocol InteractorToPresenterLeadboardProtocol: AnyObject {
    func didGetTopGenerous(_ topGenerous : [TopGenerous])
    func didGetTopAppreciated(_ topAppreciated : [TopAppreciated])
    func onError()
}

protocol PresenterToRouterLeadboardProtocol: AnyObject {
    static func createLeadboardModule() -> UIViewController
    func pushTopGenerousScreen(from view: PresenterToViewLeadboardProtocol)
    func pushTopAppreciatedScreen(from view: PresenterToViewLeadboardProtocol)


    
}
