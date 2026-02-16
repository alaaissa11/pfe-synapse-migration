//
//  MorePresenter.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import Foundation


class MorePresenter: ViewToPresenterMoreProtocol {
    
    var view: PresenterToViewMoreProtocol?
    var router: PresenterToRouterMoreProtocol?
    
    func showSettingsView() {
        router?.pushSettingsScreen(from: view!)
    }
    func showGiftShopView() {
        router?.pushGiftShopScreen(from: view!)
    }
    func showGoalsManagerView() {
        router?.pushGoalsManagerScreen(from: view!)
    }
    func showGoalsView() {
        router?.pushGoalsScreen(from: view!)
    }
    func showloginView() {
        router?.pushloginScreen(from: view!)
    }
}
