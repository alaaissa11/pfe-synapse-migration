//
//  ReconnaissanceProtocols.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//


import UIKit

protocol ViewToPresenterReconnaissanceProtocol: AnyObject {
    var view: PresenterToViewReconnaissanceProtocol? { get set }
    var interactor: PresenterToInteractorReconnaissanceProtocol? { get set }
    var router: PresenterToRouterReconnaissanceProtocol? { get set }
    func viewDidLoad()
    func showAddRecognitionView(with items: [User], isGoal: Bool)
    func showCommentView(with items: [Comments], idReconnaissance: String)
    func showothersView(with items: [Recepiant])
    func showlikeView(with items: [Recepiant])
    func showPhotoView(with items: [String])
    func addLike(_ isLike: Bool, comment: String, sender: String, recognition: String)
    var numberOfItemsReconnaisance: Int { get }
    func item(at index: Int) -> Reconnaissance
    func getAllItems() -> [Reconnaissance]
    func addRecognitionViewDidload()
    // all user
    var numberOfItemsUsers : Int {get}
    func itemUser(at index: Int) -> User
    func getAllItemsUser() -> [User]
}

protocol PresenterToViewReconnaissanceProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
    func addLikeSucceeded()
}

protocol PresenterToInteractorReconnaissanceProtocol: AnyObject {
    var presenter: InteractorToPresenterReconnaissanceProtocol? {get set}
    func addLike(isLike: Bool, comment: String, sender: String, recognition: String)
    func retrieveReconnaissances()
    func getAllUsers()
}

protocol InteractorToPresenterReconnaissanceProtocol: AnyObject {
    func onError()
    func addLikeSucceeded()
    func didRetrieveFeed(_ feed: [Reconnaissance])
    func didRetrieveUsers(_ users: [User])
}

protocol PresenterToRouterReconnaissanceProtocol: AnyObject {
    static func createReconnaissanceModule() -> UIViewController
    func pushAddRecognitionScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [User], isGoal: Bool)
    func pushCommentScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [Comments], idReconnaissance: String)
    func pushListeOthersScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [Recepiant])
    func pushListeLikeScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [Recepiant])
    func pushListePhotoScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [String])
    
}

