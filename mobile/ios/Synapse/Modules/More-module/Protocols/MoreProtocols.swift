//
//  MoreProtocols.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

protocol ViewToPresenterMoreProtocol: AnyObject {
    var view: PresenterToViewMoreProtocol? { get set }
    var router: PresenterToRouterMoreProtocol? { get set }
    func showSettingsView()
    func showGiftShopView()
    func showGoalsManagerView()
    func showGoalsView()
    func showloginView()    
}

protocol PresenterToViewMoreProtocol: AnyObject {

}

protocol PresenterToRouterMoreProtocol: AnyObject {
    static func createMoreModule() -> UIViewController
    func pushSettingsScreen(from view: PresenterToViewMoreProtocol)
    func pushGiftShopScreen(from view: PresenterToViewMoreProtocol)
    func pushGoalsManagerScreen(from view: PresenterToViewMoreProtocol)
    func pushGoalsScreen(from view: PresenterToViewMoreProtocol)
    func pushloginScreen(from view: PresenterToViewMoreProtocol)

    

    
}
