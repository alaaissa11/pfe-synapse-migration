//
//  SetGoalProtocols.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

protocol ViewToPresenterSetGoalProtocol: AnyObject {
    var view: PresenterToViewSetGoalProtocol? { get set }
    var interactor: PresenterToInteractorSetGoalProtocol? { get set }
    var router: PresenterToRouterSetGoalProtocol? { get set }
    var selectedUser : User? { get set }
    var itemsSkill : [Skill]? { get set }
    var numberOfItemsSkill : Int {get}
    func itemSkill(at index: Int) -> Skill?
    func setGoal(_ userSenderId: String, note: String, nom: String, points: String, comment: String, deadLine: String, badge: Bool, isClosed: Bool, userId: String, taskIds: [String])
}

protocol PresenterToViewSetGoalProtocol: AnyObject {
    func showError()
    func showLoading()
    func hideLoading()
    func addGoalSucceeded()
}

protocol PresenterToInteractorSetGoalProtocol: AnyObject {
    var presenter: InteractorToPresenterSetGoalProtocol? {get set}
    func setGoal(userSenderId: String , note: String, nom: String, points: String, comment: String, deadLine: String, badge: Bool, isClosed: Bool, userId: String, taskIds: [String])
}

protocol InteractorToPresenterSetGoalProtocol: AnyObject {
    func onError()
    func addGoalSucceeded()
}

protocol PresenterToRouterSetGoalProtocol: AnyObject {
    static func createSetGoalModule(with selectedUser: User, itemsSkill: [Skill]) -> UIViewController
}
