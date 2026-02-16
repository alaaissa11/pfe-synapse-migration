//
//  GiftShopPresenter.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import Foundation

class GiftShopPresenter: ViewToPresenterGiftShopProtocol {
    var view: PresenterToViewGiftShopProtocol?
    
    var interactor: PresenterToInteractorGiftShopProtocol?
    
    var router: PresenterToRouterGiftShopProtocol?
    
    private var items = [Gift](){
        didSet {
            view?.reloadData()
        }
    }
    
    private var item : UserPoints?{
        didSet {
            view?.reloadData()
        }
    }
    
    func viewDidload() {
        view?.showLoading()
        interactor?.getGiftListAPI()
    }
    
    func viewDidloadPoint() {
        view?.showLoading()
        interactor?.getUserPointsApi()
    }
    
    func getUserPoints() -> UserPoints? {
        return item
    }
    
    var numberOfItems: Int {
        items.count
    }
    
    func item(at index: Int) -> Gift {
        items[index]
        
    }
    
    func getAllItems() -> [Gift] {
        return items
    }
    
    func DemandeGiftAPI(_ giftId: String) {
        interactor?.DemandeGiftAPI(giftId)
    }
}

extension GiftShopPresenter: InteractorToPresenterGiftShopProtocol {
    
    func didGetGifts(_ gift: [Gift]) {
        view?.hideLoading()
        self.items = gift
    }
    func didGetUserPoints(_ userPoints: UserPoints) {
        view?.hideLoading()
        self.item = userPoints
    }
    func getGiftSucceeded() {
        view?.hideLoading()
        view?.getGiftSucceeded()
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}
