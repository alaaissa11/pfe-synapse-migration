//
//  AddRecognitionPresenter.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import Foundation



class AddRecognitionPresenter: ViewToPresenterAddRecognitionProtocol {
    
    var view: PresenterToViewAddRecognitionProtocol?
    
    var interactor: PresenterToInteractorAddRecognitionProtocol?
    
    var router: PresenterToRouterAddRecognitionProtocol?
    
    private var itemsSkill = [Skill](){
        didSet {
            view?.reloadData()
        }
    }
    private var recentlyRecognized = [User](){
        didSet {
            view?.reloadData()
        }
    }
    var items: [User]?
    var isGoal: Bool?


    func viewDidLoad() {
        if isGoal == false {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getListRecentlyRecognized()
        }
        }else{
        let queue = DispatchQueue(label: "API Set a goal")
        queue.async { [weak self] in
            self?.interactor?.getAllSkillApi()
        }
        }
    }

    
    func showAddRecognitionDetailsView(with selectedUsers: [User]) {
        router?.pushAddRecognitionDetailsScreen(from: view!, with: selectedUsers)
    }
    
    func showProfilRecognitionView(with collab: User) {
        router?.pushProfilRecognitionScreen(from: view!, with: collab)
    }
    
    func showSetGoalView(with selectedUser: User, itemsSkill: [Skill]) {
        router?.pushSetGoalScreen(from: view!, with: selectedUser , itemsSkill: itemsSkill)
    }
    
    var numberOfItemsSkill: Int {
        itemsSkill.count
    }
    func itemSkill(at index: Int) -> Skill {
        itemsSkill[index]
    }
    func getAllItemsSkill() -> [Skill] {
        return itemsSkill
    }
    var numberOfItemsRecently: Int {
        recentlyRecognized.count
    }
    func itemRecently(at index: Int) -> User {
        recentlyRecognized[index]
    }
    func getAllItemsRecently() -> [User] {
        return recentlyRecognized
    }
    var numberOfItems: Int {
        items?.count ?? 0
        }
    func getAllItems() -> [User] {
        return items ?? []
    }
}

extension AddRecognitionPresenter: InteractorToPresenterAddRecognitionProtocol {
    
    func didGetSkill(_ skill: [Skill]) {
        view?.hideLoading()
        self.itemsSkill = skill
    }
    func didRetrieverecentlyRecognized(_ users: [User]) {
        view?.hideLoading()
        self.recentlyRecognized = users
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}
