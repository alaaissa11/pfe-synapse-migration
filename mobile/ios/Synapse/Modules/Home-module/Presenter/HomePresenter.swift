//
//  HomePresenter.swift
//  Synapse
//
//  Created by macbook on 17/5/2022.
//

import Foundation
import UIKit

class HomePresenter: ViewToPresenterHomeProtocol {
    
    var view: PresenterToViewHomeProtocol?
    
    var interactor: PresenterToInteractorHomeProtocol?
    
    var router: PresenterToRouterHomeProtocol?
    
    private var items = [Reconnaissance](){
        didSet {
            view?.reloadData()
        }
    }
    
    private var itemPoint : UserPoints?{
        didSet {
            view?.reloadData()
        }
    }
    
    private var itemsNotif = [Notification](){
        didSet {
            view?.reloadData()
        }
    }
    private var itemsGoals = [Goal](){
        didSet {
            view?.reloadData()
        }
    }
    private var itemsTeam = [User](){
        didSet {
            view?.reloadData()
        }
    }
    private var itemsAllusers = [User](){
        didSet {
            view?.reloadData()
        }
    }
 

    func viewDidLoad() {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getUserPointsApi()
        }
        queue.async { [weak self] in
            self?.interactor?.getNotificationApi()
        }
        queue.async { [weak self] in
            self?.interactor?.retrieveReconnaissances()
        }
        queue.async { [weak self] in
            self?.interactor?.getGoalsby()
        }
        queue.async { [weak self] in
            self?.interactor?.getUserById()
        }
    }
    func setGoalViewDidload() {
        let queue = DispatchQueue(label: "API Set a goal")
        queue.async { [weak self] in
            self?.interactor?.getTeamApi()
        }
    }
    func addRecognitionViewDidload() {
        let queue = DispatchQueue(label: "API add recognition")
        queue.async { [weak self] in
            self?.interactor?.getAllUsers()
        }
    }
    func showNotificationsView(with itemsNotif: [Notification]) {
        router?.pushNotificationsScreen(from: view!, with: itemsNotif)
    }
    func showRecognitionsView() {
        router?.pushRecognitionsScreen(from: view!)
    }
    func showGoalsView() {
        router?.pushGoalsScreen(from: view!)
    }
    func showGoalsManagerView() {
        router?.pushGoalsManagerScreen(from: view!)
    }
    func showProfilView() {
        router?.pushProfilScreen(from: view!)
    }
    func  showAddRecognitionView(with items: [User], isGoal: Bool) {
        router?.pushAddRecognitionScreen(from: view!, with: items, isGoal: isGoal)
    }
    func  showSetGoalView(with items: [User], isGoal: Bool) {
        router?.pushSetGoalScreen(from: view!, with: items, isGoal: isGoal)
    }
    func  showHistoryView() {
        router?.pushHistoryScreen(from: view!)
    }
    
    
    func getUserPoints() -> UserPoints? {
        return itemPoint
    }
    
    // Notification
    var numberOfItems: Int {
        itemsNotif.count
    }
    
    func itemNotif(at index: Int) -> Notification {
        itemsNotif[index]
    }
    
    func getAllItemsNotif() -> [Notification] {
        return itemsNotif
    }
    // Reconnaissance
    
    var numberOfItemsReconnaisance: Int {
        items.count
    }
        func item(at index: Int) -> Reconnaissance {
        items[index]
    }
    func getAllItems() -> [Reconnaissance] {
        return items
    }
    
    // Goals
    var numberOfItemsGoals: Int {
        itemsGoals.count
    }
        func itemGoal(at index: Int) -> Goal {
        itemsGoals[index]
    }
    func getAllItemsGoals() -> [Goal] {
        return itemsGoals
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
    
    // allUser
    var numberOfItemsUsers: Int {
        itemsAllusers.count
    }
    
    func itemUser(at index: Int) -> User {
        itemsAllusers[index]
    }
    
    func getAllItemsUser() -> [User] {
        return itemsAllusers
    }
}

extension HomePresenter: InteractorToPresenterHomeProtocol {
 
    func didGetUserPoints(_ userPoints: UserPoints) {
        view?.hideLoading()
        self.itemPoint = userPoints
    }
    func didGetNotification(_ notification: [Notification]) {
        view?.hideLoading()
        self.itemsNotif = notification
    }
    func didRetrieveFeed(_ feed: [Reconnaissance]) {
        view?.hideLoading()
        self.items = feed
    }
    func didRetrieveGoals(_ goals: [Goal]) {
        view?.hideLoading()
        self.itemsGoals = goals
    }
    func didGetTeam(_ team: [User]) {
        view?.hideLoading()
       self.itemsTeam = team
   }

    func didRetrieveUsers(_ users: [User]) {
        view?.hideLoading()
        self.itemsAllusers = users
    }
    
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}

