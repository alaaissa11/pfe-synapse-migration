//
//  GoalsProtocols.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

protocol ViewToPresenterGoalsProtocol: AnyObject {
    var view: PresenterToViewGoalsProtocol? { get set }
    var interactor: PresenterToInteractorGoalsProtocol? { get set }
    var router: PresenterToRouterGoalsProtocol? { get set }
    func showMyDetailsGoalView(with goal: Goal)
    func viewDidLoad()
    var numberOfItemsGoals: Int { get }
    func itemGoal(at index: Int) -> Goal
    func getAllItemsGoals() -> [Goal]
    func getFilterItemsMyGoals(type: GoalFilterType)
}

protocol PresenterToViewGoalsProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorGoalsProtocol: AnyObject {
    var presenter: InteractorToPresenterGoalsProtocol? {get set}
    func getGoalsby()
}

protocol InteractorToPresenterGoalsProtocol: AnyObject {
    func didRetrieveGoals(_ goals: [Goal])
    func onError()
}

protocol PresenterToRouterGoalsProtocol: AnyObject {
    static func createGoalsModule() -> UIViewController
    func pushMyDetailsGoalScreen(from view: PresenterToViewGoalsProtocol, with goal: Goal)
}

