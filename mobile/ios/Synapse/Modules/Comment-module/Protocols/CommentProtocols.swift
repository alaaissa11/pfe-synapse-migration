//
//  CommentProtocols.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import UIKit

protocol ViewToPresenterCommentProtocol: AnyObject {
    var view: PresenterToViewCommentProtocol? { get set }
    var interactor: PresenterToInteractorCommentProtocol? { get set }
    var router: PresenterToRouterCommentProtocol? { get set }
    
    func viewDidLoad()
    func addComment(_ isLike: Bool, comment: String, sender: String, recognition: String,isGoalComment:Bool)
    var items : [Comments]? { get set }
    var numberOfItems : Int {get}
    func item(at index: Int) -> Comments?
    var idReconnaissance : String {get set}
    var isGoalComment : Bool {get set}
}

protocol PresenterToViewCommentProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
    func addCommentSucceeded()
}

protocol PresenterToInteractorCommentProtocol: AnyObject {
    var presenter: InteractorToPresenterCommentProtocol? {get set}
    func addComment(isLike: Bool, comment: String, sender: String, recognition: String, isGoalComment: Bool)
}

protocol InteractorToPresenterCommentProtocol: AnyObject {
    func onError()
    func addCommentSucceeded(for goal: Goal?)
}

protocol PresenterToRouterCommentProtocol: AnyObject {
    static func createCommentModule(with items: [Comments], idReconnaissance: String,isGoalComment:Bool) -> UIViewController
}

