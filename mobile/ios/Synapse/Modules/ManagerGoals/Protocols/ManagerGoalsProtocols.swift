//
//  ManagerGoalsProtocols.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

protocol ViewToPresenterManagerGoalsProtocol: AnyObject {
    var view: PresenterToViewManagerGoalsProtocol? { get set }
    var interactor: PresenterToInteractorManagerGoalsProtocol? { get set }
    var router: PresenterToRouterManagerGoalsProtocol? { get set }
    func showDetailsGoalView(with goal: Goal)
    func showTeamDetailsGoalView(with goal: Goal)
    func viewDidLoad()
    func setGoalViewDidload()
    func showSetGoalView(with items: [User], isGoal: Bool)
    func getFilterItemsMyGoals(type: GoalFilterType)
    
    var numberOfItemsGoals: Int { get }
    func itemGoal(at index: Int) -> Goal
    func getAllItemsGoals() -> [Goal]
    
    var numberOfItemsGoalsTeam: Int { get }
    func itemGoalTeam(at index: Int) -> Goal
    func getAllItemsGoalsTeam() -> [Goal]
    
    //Team
    var numberOfItemsTeam : Int {get}
    func itemTeam(at index: Int) -> User
    func getAllItemsTeam() -> [User]
    

}

protocol PresenterToViewManagerGoalsProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorManagerGoalsProtocol: AnyObject {
    var presenter: InteractorToPresenterManagerGoalsProtocol? {get set}
    func getGoalsbyManagerId()
    func getGoalsby()
    func getTeamApi()
}

protocol InteractorToPresenterManagerGoalsProtocol: AnyObject {
    func didRetrieveGoals(_ goals: [Goal])
    func didRetrieveMyGoals(_ goals: [Goal])
    func didGetTeam(_ team : [User])
    func onError()
}

protocol PresenterToRouterManagerGoalsProtocol: AnyObject {
    static func createManagerGoalsModule() -> UIViewController
    func pushDetailsGoalScreen(from view: PresenterToViewManagerGoalsProtocol, with goal: Goal)
    func pushTeamDetailsGoalScreen(from view: PresenterToViewManagerGoalsProtocol, with goal: Goal)
    func pushSetGoalScreen(from view: PresenterToViewManagerGoalsProtocol, with items: [User], isGoal: Bool)
}

