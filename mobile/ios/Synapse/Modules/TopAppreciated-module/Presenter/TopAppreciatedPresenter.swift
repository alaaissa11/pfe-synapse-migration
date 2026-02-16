//
//  TopAppreciatedPresenter.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//


import Foundation

class TopAppreciatedPresenter: ViewToPresenterTopAppreciatedProtocol {
  

    var view: PresenterToViewTopAppreciatedProtocol?
    
    var interactor: PresenterToInteractorTopAppreciatedProtocol?
    
    var router: PresenterToRouterTopAppreciatedProtocol?
    
    private var itemsTopAppreciated = [TopAppreciated](){
            didSet {
                view?.reloadData()
            }
        }
    func getTopAppreciatedListFiltredAPI(_ month: Int, year: Int) {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getTopAppreciatedListFiltredAPI(month, year: year)
    }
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

extension TopAppreciatedPresenter: InteractorToPresenterTopAppreciatedProtocol {
    func didGetTopAppreciated(_ topAppreciated: [TopAppreciated]) {
        view?.hideLoading()
        self.itemsTopAppreciated = topAppreciated
    }
  
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
}
