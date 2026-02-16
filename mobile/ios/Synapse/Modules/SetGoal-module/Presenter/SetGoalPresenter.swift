//
//  SetGoalPresenter.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import Foundation

class SetGoalPresenter: ViewToPresenterSetGoalProtocol {
    
    var view: PresenterToViewSetGoalProtocol?
    
    var interactor: PresenterToInteractorSetGoalProtocol?
    
    var router: PresenterToRouterSetGoalProtocol?
    
    var selectedUser: User?
    
    var itemsSkill: [Skill]?
    
    var numberOfItemsSkill: Int {
        itemsSkill?.count ?? 0
    }
    func itemSkill(at index: Int) -> Skill? {
        itemsSkill?[index]
    }
    func setGoal(_ userSenderId: String, note: String, nom: String, points: String, comment: String, deadLine: String, badge: Bool, isClosed: Bool, userId: String, taskIds: [String]) {
        interactor?.setGoal(userSenderId: userSenderId , note: note, nom: nom, points: points, comment: comment, deadLine: deadLine, badge: badge, isClosed: isClosed, userId: userId, taskIds: taskIds)
    }
}

extension SetGoalPresenter: InteractorToPresenterSetGoalProtocol {
    
    func addGoalSucceeded() {
        view?.hideLoading()
        view?.addGoalSucceeded()
    }
    
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}
