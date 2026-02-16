//
//  GoalsPresenter.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import Foundation

class GoalsPresenter: ViewToPresenterGoalsProtocol {
    
    
    var view: PresenterToViewGoalsProtocol?
    
    var interactor: PresenterToInteractorGoalsProtocol?
    
    var router: PresenterToRouterGoalsProtocol?
    
    func showMyDetailsGoalView(with goal: Goal) {
        router?.pushMyDetailsGoalScreen(from: view!, with: goal)
    }
    
    func viewDidLoad() {
        view?.showLoading()
        interactor?.getGoalsby()
    }
    private var itemsGoals = [Goal](){
        didSet {
            view?.reloadData()
            itemsMyGoalsToShow = itemsGoals
        }
    }
    
    private var itemsMyGoalsToShow = [Goal](){
        didSet {
            view?.reloadData()
        }
    }
    
    func getFilterItemsMyGoals(type: GoalFilterType) {
        switch type {
        case .all:
            itemsMyGoalsToShow = itemsGoals
        case .done:
            itemsMyGoalsToShow = itemsGoals.filter{$0.isClosed == true}
            
        case .inProgress:
            itemsMyGoalsToShow = itemsGoals.filter{$0.isClosed == false}
            
        }
    }
    
    var numberOfItemsGoals: Int {
        itemsMyGoalsToShow.count
    }
    
    func itemGoal(at index: Int) -> Goal {
        itemsMyGoalsToShow[index]
    }
    
    func getAllItemsGoals() -> [Goal] {
        return itemsMyGoalsToShow
    }
    
}

extension GoalsPresenter: InteractorToPresenterGoalsProtocol {
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
    func didRetrieveGoals(_ goals: [Goal]) {
        view?.hideLoading()
        self.itemsGoals = goals
    }
}
