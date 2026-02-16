//
//  HomeProtocols.swift
//  Synapse
//
//  Created by macbook on 11/5/2022.
//

import UIKit

protocol ViewToPresenterHomeProtocol: AnyObject {
    var view: PresenterToViewHomeProtocol? { get set }
    var interactor: PresenterToInteractorHomeProtocol? { get set }
    var router: PresenterToRouterHomeProtocol? { get set }
    func showNotificationsView(with itemsNotif: [Notification])
    func showRecognitionsView()
    func showGoalsView()
    func showGoalsManagerView()
    func showProfilView()
    func showAddRecognitionView(with items: [User], isGoal: Bool)
    func showSetGoalView(with items: [User], isGoal: Bool)
    func showHistoryView()
    
    func viewDidLoad()
    func setGoalViewDidload()
    func addRecognitionViewDidload()
    func getUserPoints() -> UserPoints?
    
    var numberOfItems : Int {get}
    func itemNotif(at index: Int) -> Notification
    func getAllItemsNotif() -> [Notification]
    
   // Rconnaisannce
    var numberOfItemsReconnaisance: Int { get }
    func item(at index: Int) -> Reconnaissance
    func getAllItems() -> [Reconnaissance]
    
    // Goals
    var numberOfItemsGoals: Int { get }
    func itemGoal(at index: Int) -> Goal
    func getAllItemsGoals() -> [Goal]
    
    //Team
    var numberOfItemsTeam : Int {get}
    func itemTeam(at index: Int) -> User
    func getAllItemsTeam() -> [User]

    // all user
    var numberOfItemsUsers : Int {get}
    func itemUser(at index: Int) -> User
    func getAllItemsUser() -> [User]
    
}

protocol PresenterToViewHomeProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorHomeProtocol: AnyObject {
    var presenter: InteractorToPresenterHomeProtocol? {get set}
    func getUserPointsApi()
    func getNotificationApi()
    func retrieveReconnaissances()
    func getGoalsby()
    func getTeamApi()
    func getAllUsers()
    func getUserById()

}

protocol InteractorToPresenterHomeProtocol: AnyObject {
    func didGetUserPoints(_ userPoints : UserPoints)
    func didGetNotification(_ notification : [Notification])
    func didRetrieveFeed(_ feed: [Reconnaissance])
    func didRetrieveUsers(_ users: [User])
    func didRetrieveGoals(_ goals: [Goal])
    func didGetTeam(_ team : [User])
    func onError()
    
}

protocol PresenterToRouterHomeProtocol: AnyObject {
    static func createHomeModule() -> UIViewController
    func pushNotificationsScreen(from view: PresenterToViewHomeProtocol, with itemsNotif: [Notification])
    func pushRecognitionsScreen(from view: PresenterToViewHomeProtocol)
    func pushGoalsScreen(from view: PresenterToViewHomeProtocol)
    func pushGoalsManagerScreen(from view: PresenterToViewHomeProtocol)
    func pushProfilScreen(from view: PresenterToViewHomeProtocol)
    func pushAddRecognitionScreen(from view: PresenterToViewHomeProtocol, with items: [User], isGoal: Bool)
    func pushSetGoalScreen(from view: PresenterToViewHomeProtocol, with items: [User], isGoal: Bool)
    func pushHistoryScreen(from view: PresenterToViewHomeProtocol)
}
