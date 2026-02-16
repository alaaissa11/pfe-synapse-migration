//
//  ProfilPresenter.swift
//  Synapse
//
//  Created by macbook on 16/5/2022.
//

import Foundation


class ProfilPresenter: ViewToPresenterProfilProtocol {
    
    var view: PresenterToViewProfilProtocol?
    
    var interactor: PresenterToInteractorProfilProtocol?
    
    var router: PresenterToRouterProfilProtocol?
    
    private var items = [Badge](){
        didSet {
            view?.reloadData()
        }
    }
    func viewDidLoad() {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getListBadgesApi()
        }
    }
    
    var numberOfItems: Int {
        items.count
    }
    func item(at index: Int) -> Badge {
        items[index]
    }
    func getAllItems() -> [Badge] {
        return items
    }
    
    func showEditProfilView() {
        router?.pushEditProfilScreen(from: view!)
    }
    func showGiftShopView() {
        router?.pushGiftShopScreen(from: view!)
    }
    
    
    
    
}

extension ProfilPresenter: InteractorToPresenterProfilProtocol {
    func didGetUserBadges(_ userBadges: [Badge]) {
        view?.hideLoading()
        self.items = userBadges
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}


