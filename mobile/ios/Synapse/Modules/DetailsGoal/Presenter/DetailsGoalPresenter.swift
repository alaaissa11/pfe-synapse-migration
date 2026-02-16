//
//  DetailsGoalPresenter.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import Foundation


class DetailsGoalPresenter: ViewToPresenterDetailsGoalProtocol {
   
    var view: PresenterToViewDetailsGoalProtocol?
    
    var interactor: PresenterToInteractorDetailsGoalProtocol?
    
    var router: PresenterToRouterDetailsGoalProtocol?
    
    func viewDidLoad() {
        view?.showLoading()
    }
    func updateTasks(list: [UpdateTask]){
        interactor?.UpdateTasks(list: list)
    }
    func  showCommentView(with items: [Comments], idReconnaissance: String) {
        router?.pushCommentScreen(from: view!, with: items, idReconnaissance: idReconnaissance)
    }
    func getGoalBy(id : String){
        interactor?.getGoalBy(id: id)
    }
    func updateGoal(_ id: String, recompense: Bool){
        interactor?.updateGoal(id: id, recompense: recompense)
    }
}

extension DetailsGoalPresenter: InteractorToPresenterDetailsGoalProtocol {
    
    func updateTasksSucceeded() {
        view?.hideLoading()
        view?.updateTasksSucceeded()
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    func updateGoal(goal:Goal){
        view?.updateGoalWith(goal: goal)
    }
    func updateGoalSucceeded() {
        view?.hideLoading()
        view?.updateGoalSucceeded()
    }
}
