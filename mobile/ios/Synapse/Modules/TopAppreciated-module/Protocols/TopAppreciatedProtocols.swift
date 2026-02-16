//
//  TopAppreciatedProtocols.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit

protocol ViewToPresenterTopAppreciatedProtocol: AnyObject {
    var view: PresenterToViewTopAppreciatedProtocol? { get set }
    var interactor: PresenterToInteractorTopAppreciatedProtocol? { get set }
    var router: PresenterToRouterTopAppreciatedProtocol? { get set }
    
    func getTopAppreciatedListFiltredAPI(_ month: Int, year: Int)
    var numberOfItemsTopAppreciated : Int {get}
    func itemTopAppreciated(at index: Int) -> TopAppreciated
    func getAllItemsTopAppreciated() -> [TopAppreciated]

}

protocol PresenterToViewTopAppreciatedProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorTopAppreciatedProtocol: AnyObject {
    var presenter: InteractorToPresenterTopAppreciatedProtocol? {get set}
    func getTopAppreciatedListFiltredAPI(_ month: Int, year: Int)

}

protocol InteractorToPresenterTopAppreciatedProtocol: AnyObject {
    func didGetTopAppreciated(_ topAppreciated : [TopAppreciated])
    func onError()
}

protocol PresenterToRouterTopAppreciatedProtocol: AnyObject {
    static func createTopAppreciatedModule() -> UIViewController

}
