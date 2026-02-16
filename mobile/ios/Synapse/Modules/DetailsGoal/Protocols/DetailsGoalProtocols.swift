//
//  DetailsGoalProtocols.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

protocol ViewToPresenterDetailsGoalProtocol: AnyObject {
    var view: PresenterToViewDetailsGoalProtocol? { get set }
    var interactor: PresenterToInteractorDetailsGoalProtocol? { get set }
    var router: PresenterToRouterDetailsGoalProtocol? { get set }
    func viewDidLoad()
    func updateTasks(list: [UpdateTask])
    func updateGoal(_ id: String, recompense: Bool)

    func showCommentView(with items: [Comments], idReconnaissance: String)
    func getGoalBy(id : String)
}

protocol PresenterToViewDetailsGoalProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
    func updateTasksSucceeded()
    func updateGoalWith(goal:Goal)
    func updateGoalSucceeded()

}

protocol PresenterToInteractorDetailsGoalProtocol: AnyObject {
    var presenter: InteractorToPresenterDetailsGoalProtocol? {get set}
    func UpdateTasks(list: [UpdateTask])
    func getGoalBy(id : String)
    func updateGoal(id: String, recompense: Bool)

}

protocol InteractorToPresenterDetailsGoalProtocol: AnyObject {
    func onError()
    func updateTasksSucceeded()
    func updateGoal(goal:Goal)
    func updateGoalSucceeded()
}

protocol PresenterToRouterDetailsGoalProtocol: AnyObject {
    static func createDetailsGoalModule(fromManager : Bool) -> UIViewController
    func pushCommentScreen(from view: PresenterToViewDetailsGoalProtocol, with items: [Comments], idReconnaissance: String)

}
