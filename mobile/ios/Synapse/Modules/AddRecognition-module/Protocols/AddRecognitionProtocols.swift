//
//  AddRecognitionProtocols.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit

protocol ViewToPresenterAddRecognitionProtocol: AnyObject {
    var view: PresenterToViewAddRecognitionProtocol? { get set }
    var interactor: PresenterToInteractorAddRecognitionProtocol? { get set }
    var router: PresenterToRouterAddRecognitionProtocol? { get set }
    func showAddRecognitionDetailsView(with selectedUsers: [User])
    func showProfilRecognitionView(with collab: User)
    func showSetGoalView(with selectedUser: User, itemsSkill: [Skill])
    var items : [User]? { get set }
    var isGoal : Bool? { get set }
    func viewDidLoad()
    // Skill
    var numberOfItemsSkill : Int {get}
    func itemSkill(at index: Int) -> Skill
    func getAllItemsSkill() -> [Skill]
    // Recently Recognized
    var numberOfItemsRecently : Int {get}
    func itemRecently(at index: Int) -> User
    func getAllItemsRecently() -> [User]
    var numberOfItems : Int {get}
    func getAllItems() -> [User]
}

protocol PresenterToViewAddRecognitionProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorAddRecognitionProtocol: AnyObject {
    var presenter: InteractorToPresenterAddRecognitionProtocol? {get set}
    func getAllSkillApi()
    func getListRecentlyRecognized()
}

protocol InteractorToPresenterAddRecognitionProtocol: AnyObject {
    func didGetSkill(_ skill : [Skill])
    func didRetrieverecentlyRecognized(_ users: [User])
    func onError()
}

protocol PresenterToRouterAddRecognitionProtocol: AnyObject {
    static func createAddRecognitionModule(with items: [User], isGoal: Bool) -> UIViewController
    func pushAddRecognitionDetailsScreen(from view: PresenterToViewAddRecognitionProtocol, with selectedUsers: [User])
    func pushProfilRecognitionScreen(from view: PresenterToViewAddRecognitionProtocol, with collab: User)
    func pushSetGoalScreen(from view: PresenterToViewAddRecognitionProtocol, with selectedUser: User, itemsSkill: [Skill])
    
}
