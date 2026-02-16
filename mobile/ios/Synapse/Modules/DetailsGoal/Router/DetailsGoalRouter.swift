//
//  DetailsGoalRouter.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit


class DetailsGoalRouter: PresenterToRouterDetailsGoalProtocol {
    
    static func createDetailsGoalModule(fromManager : Bool) -> UIViewController {
        
       let view = goalsStoryboard.instantiateViewController(withIdentifier: String(describing: DetailsGoalViewController.self)) as! DetailsGoalViewController
        let presenter: ViewToPresenterDetailsGoalProtocol & InteractorToPresenterDetailsGoalProtocol = DetailsGoalPresenter()
        let interactor: PresenterToInteractorDetailsGoalProtocol = DetailsGoalInteractor()
        let router: PresenterToRouterDetailsGoalProtocol = DetailsGoalRouter()
            
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        view.isManager = fromManager
        
        return view
    }
    
    func pushCommentScreen(from view: PresenterToViewDetailsGoalProtocol, with items: [Comments], idReconnaissance: String) {
        let commentView = CommentRouter.createCommentModule(with: items, idReconnaissance: idReconnaissance, isGoalComment: true)

        if let sourceView = view as? UIViewController, let commentVC = commentView as? CommentViewController  {
            sourceView.present(commentVC, animated: true)
          
        }
    }

    static var goalsStoryboard: UIStoryboard {
        return UIStoryboard(name: "Goals", bundle: Bundle.main)
    }
    
}
