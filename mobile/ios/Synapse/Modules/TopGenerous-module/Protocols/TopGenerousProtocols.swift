//
//  TopGenerousProtocols.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit

protocol ViewToPresenterTopGenerousProtocol: AnyObject {
    var view: PresenterToViewTopGenerousProtocol? { get set }
    var interactor: PresenterToInteractorTopGenerousProtocol? { get set }
    var router: PresenterToRouterTopGenerousProtocol? { get set }
    
    func getTopGenerousListAPI(_ month: Int, year: Int)
    var numberOfItems : Int {get}
    func item(at index: Int) -> TopGenerous
    func getAllItems() -> [TopGenerous]
    

}

protocol PresenterToViewTopGenerousProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorTopGenerousProtocol: AnyObject {
    var presenter: InteractorToPresenterTopGenerousProtocol? {get set}
    func getTopGenerousListAPI(_ month: Int, year: Int)

}

protocol InteractorToPresenterTopGenerousProtocol: AnyObject {
    func didGetTopGenerous(_ topGenerous : [TopGenerous])
    func onError()
}

protocol PresenterToRouterTopGenerousProtocol: AnyObject {
    static func createTopGenerousModule() -> UIViewController

}
