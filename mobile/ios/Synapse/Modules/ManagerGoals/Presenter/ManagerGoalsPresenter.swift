//
//  ManagerGoalsPresenter.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import Foundation

class ManagerGoalsPresenter: ViewToPresenterManagerGoalsProtocol {
    
    var view: PresenterToViewManagerGoalsProtocol?
    
    var interactor: PresenterToInteractorManagerGoalsProtocol?
    
    var router: PresenterToRouterManagerGoalsProtocol?
    
    private var itemsGoals = [Goal](){
        didSet {
            itemsMyGoalsToShow = itemsGoals
        }
    }
    
    private var itemsMyGoalsToShow = [Goal](){
        didSet {
            view?.reloadData()
        }
    }
    
    var distictsIDs = [String]()
    
    private var itemsGoalsTeam = [Goal](){
        didSet {
            distictsIDs = getRecIDs()
            view?.reloadData()
        }
    }
    
    func getRecIDs() -> [String]{
        let ids = self.itemsGoalsTeam.map({ (goal: Goal) -> String in
            goal.userRec?.id ?? ""
        })
        return Array(Set(ids)).filter { $0 != SessionManager.shared.connectedUser?.userID}
    }
    
    private var itemsTeam = [User](){
        didSet {
            view?.reloadData()
        }
    }
    
    private var itemsSkill = [Skill](){
        didSet {
            view?.reloadData()
        }
    }
    
    func viewDidLoad() {
        view?.showLoading()
        interactor?.getGoalsbyManagerId()
        interactor?.getGoalsby()
    }
    
    func setGoalViewDidload() {
        view?.showLoading()
        let queue = DispatchQueue(label: "API Set a goal")
        queue.async { [weak self] in
            self?.interactor?.getTeamApi()
        }
    }
    
    func showDetailsGoalView(with goal: Goal) {
        router?.pushDetailsGoalScreen(from: view!, with: goal)
    }
    
    func showTeamDetailsGoalView(with goal: Goal) {
        router?.pushTeamDetailsGoalScreen(from: view!, with: goal)
    }
    
    func showSetGoalView(with items: [User], isGoal: Bool) {
        router?.pushSetGoalScreen(from: view!, with: items, isGoal: isGoal)
    }
    
    var numberOfItemsGoals: Int {
        itemsMyGoalsToShow.count
    }
    
    func itemGoal(at index: Int) -> Goal {
        itemsMyGoalsToShow[index]
    }
    
    func getAllItemsGoals() -> [Goal] {
        return  itemsMyGoalsToShow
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
    
    // Team Goal
    var numberOfItemsGoalsTeam: Int {
        itemsGoalsTeam.count
    }
    
    func itemGoalTeam(at index: Int) -> Goal {
        itemsGoalsTeam[index]
    }
    
    func getAllItemsGoalsTeam() -> [Goal] {
        return itemsGoalsTeam
    }
    
    // Get Team
    var numberOfItemsTeam: Int {
        itemsTeam.count
    }
    
    func itemTeam(at index: Int) -> User {
        itemsTeam[index]
    }
    
    func getAllItemsTeam() -> [User] {
        return itemsTeam
    }
    
    
}

extension ManagerGoalsPresenter: InteractorToPresenterManagerGoalsProtocol {
    func didRetrieveGoals(_ goals: [Goal]) {
        view?.hideLoading()
        self.itemsGoalsTeam = goals
        NotificationCenter.default.post(name: NSNotification.Name("MyGoals"), object: nil)
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
    func didGetTeam(_ team: [User]) {
        self.itemsTeam = team
    }

    func didRetrieveMyGoals(_ goals: [Goal]) {
        self.itemsGoals = goals
        view?.hideLoading()
    }
    
}
