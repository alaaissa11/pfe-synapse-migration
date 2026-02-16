//
//  LeadboardPresenter.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import Foundation


class LeadboardPresenter: ViewToPresenterLeadboardProtocol {
 
    var view: PresenterToViewLeadboardProtocol?
    
    var interactor: PresenterToInteractorLeadboardProtocol?
    
    var router: PresenterToRouterLeadboardProtocol?
    
    private var items = [TopGenerous](){
            didSet {
                view?.reloadData()
            }
        }
    
    private var itemsTopAppreciated = [TopAppreciated](){
            didSet {
                view?.reloadData()
            }
        }
  
    
    func showTopGenerouslView() {
        router?.pushTopGenerousScreen(from: view!)
    }
    
    func showTopAppreciatedlView() {
        router?.pushTopAppreciatedScreen(from: view!)
    }
    
    func getTopAppreciatedListAPI(_ month: Int, year: Int) {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getTopAppreciatedListAPI(month, year: year)
    }
    }
    func getTopGenerousListAPI(_ month: Int, year: Int) {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getTopGenerousListAPI(month, year: year)
        }
    }
    var numberOfItems: Int {
        items.count
    }
    
    func item(at index: Int) -> TopGenerous {
        items[index]
        
    }
    func getAllItems() -> [TopGenerous] {
        return items
    }
    
    func getAllItemsTopAppreciated() -> [TopAppreciated] {
        return itemsTopAppreciated
    }
    
    var numberOfItemsTopAppreciated: Int {
        itemsTopAppreciated.count
    }
    
    func itemTopAppreciated(at index: Int) -> TopAppreciated {
        itemsTopAppreciated[index]
        
    }
    

    
}

extension LeadboardPresenter: InteractorToPresenterLeadboardProtocol {
    func didGetTopGenerous(_ topGenerous: [TopGenerous]) {
        view?.hideLoading()
        self.items = topGenerous
    }
    func didGetTopAppreciated(_ topAppreciated: [TopAppreciated]) {
        view?.hideLoading()
        self.itemsTopAppreciated = topAppreciated
    }
  
    func onError() {
        view?.hideLoading()
        view?.showError()
    }

}
