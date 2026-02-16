//
//  CommentRouter.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import UIKit


class CommentRouter: PresenterToRouterCommentProtocol {
    
    static func createCommentModule(with items: [Comments], idReconnaissance: String,isGoalComment: Bool) -> UIViewController {
        
        let view = reconnaissanceStoryboard.instantiateViewController(withIdentifier: String(describing: CommentViewController.self)) as! CommentViewController
        let presenter: ViewToPresenterCommentProtocol & InteractorToPresenterCommentProtocol = CommentPresenter()
        let interactor: PresenterToInteractorCommentProtocol = CommentInteractor()
        let router: PresenterToRouterCommentProtocol = CommentRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        presenter.items = items
        presenter.idReconnaissance = idReconnaissance
        presenter.isGoalComment = isGoalComment
        
        return view
    }
    
    static var reconnaissanceStoryboard: UIStoryboard {
        return UIStoryboard(name: "Reconnaissance", bundle: Bundle.main)
    }
}
