//
//  TopGenerousPresenter.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import Foundation

class TopGenerousPresenter: ViewToPresenterTopGenerousProtocol {
    
    var view: PresenterToViewTopGenerousProtocol?
    
    var interactor: PresenterToInteractorTopGenerousProtocol?
    
    var router: PresenterToRouterTopGenerousProtocol?
    
    private var items = [TopGenerous](){
            didSet {
                view?.reloadData()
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
    
 
    
}

extension TopGenerousPresenter: InteractorToPresenterTopGenerousProtocol {
    func didGetTopGenerous(_ topGenerous: [TopGenerous]) {
        view?.hideLoading()
        self.items = topGenerous
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
}
