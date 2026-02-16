//
//  ReconnaissancePresenter.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//

import Foundation


class ReconnaissancePresenter: ViewToPresenterReconnaissanceProtocol {
    
    var view: PresenterToViewReconnaissanceProtocol?
    
    var interactor: PresenterToInteractorReconnaissanceProtocol?
    
    var router: PresenterToRouterReconnaissanceProtocol?
    
    
    private var items = [Reconnaissance](){
        didSet {
            view?.reloadData()
        }
    }
    private var itemsAllusers = [User](){
        didSet {
            view?.reloadData()
        }
    }
    
    func viewDidLoad() {
        view?.showLoading()
        let queue = DispatchQueue(label: "API fil recognition")
        queue.async { [weak self] in
            self?.interactor?.retrieveReconnaissances()
        }
    }
    
    func addRecognitionViewDidload() {
        let queue = DispatchQueue(label: "API add recognition")
        queue.async { [weak self] in
            self?.interactor?.getAllUsers()
        }
    }
    var numberOfItemsReconnaisance: Int {
        items.count
    }
    func item(at index: Int) -> Reconnaissance {
        items[index]
    }
    func getAllItems() -> [Reconnaissance] {
        return items
    }
    // allUser
    var numberOfItemsUsers: Int {
        itemsAllusers.count
    }
    
    func itemUser(at index: Int) -> User {
        itemsAllusers[index]
    }
    
    func getAllItemsUser() -> [User] {
        return itemsAllusers
    }
    
    func addLike(_ isLike: Bool, comment: String, sender: String, recognition: String){
        interactor?.addLike(isLike: isLike, comment: comment, sender: sender, recognition: recognition)
    }
    func  showAddRecognitionView(with items: [User], isGoal: Bool) {
        router?.pushAddRecognitionScreen(from: view!, with: items, isGoal: isGoal)
    }
    func  showCommentView(with items: [Comments], idReconnaissance: String) {
        router?.pushCommentScreen(from: view!, with: items, idReconnaissance: idReconnaissance)
    }
    func  showothersView(with items: [Recepiant]) {
        router?.pushListeOthersScreen(from: view!, with: items)
    }
    func  showlikeView(with items: [Recepiant]) {
        router?.pushListeLikeScreen(from: view!, with: items)
    }
    func showPhotoView(with items: [String]) {
        router?.pushListePhotoScreen(from: view!, with: items)
    }
    
    
}

extension ReconnaissancePresenter: InteractorToPresenterReconnaissanceProtocol {
    
    func addLikeSucceeded() {
        view?.addLikeSucceeded()
//        view?.reloadData()
    }
    func didRetrieveFeed(_ feed: [Reconnaissance]) {
        view?.hideLoading()
        self.items = feed
    }
    func didRetrieveUsers(_ users: [User]) {
        self.itemsAllusers = users
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
}

