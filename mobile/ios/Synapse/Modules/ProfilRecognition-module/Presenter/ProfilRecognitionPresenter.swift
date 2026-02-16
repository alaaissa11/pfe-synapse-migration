//
//  ProfilRecognitionPresenter.swift
//  Synapse
//
//  Created by macbook on 5/7/2022.
//

import Foundation

class ProfilRecognitionPresenter: ViewToPresenterProfilRecognitionProtocol {
   

    var view: PresenterToViewProfilRecognitionProtocol?
    
    var interactor: PresenterToInteractorProfilRecognitionProtocol?
    
    var router: PresenterToRouterProfilRecognitionProtocol?
    
    var collab : User?

    func getCollab() -> User? {
        return collab
    }

    private var items = [Badge](){
        didSet {
            view?.reloadData()
        }
    }
    func viewDidLoad(id: String) {
        interactor?.getListBadgesApi(id: id)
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

    
}

extension ProfilRecognitionPresenter: InteractorToPresenterProfilRecognitionProtocol {
  
    func didGetUserBadges(_ userBadges: [Badge]) {
        view?.hideLoading()
        self.items = userBadges
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }

}
