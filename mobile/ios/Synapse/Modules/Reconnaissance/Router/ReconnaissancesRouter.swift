//
//  ReconnaissancesRouter.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//

import UIKit


class ReconnaissanceRouter: PresenterToRouterReconnaissanceProtocol {
 
    static func createReconnaissanceModule() -> UIViewController {
        
       let view = reconnaissanceStoryboard.instantiateViewController(withIdentifier: String(describing: ReconnaissancesViewController.self)) as! ReconnaissancesViewController
        let presenter: ViewToPresenterReconnaissanceProtocol & InteractorToPresenterReconnaissanceProtocol = ReconnaissancePresenter()
        let interactor: PresenterToInteractorReconnaissanceProtocol = ReconnaissanceInteractor()
        let router: PresenterToRouterReconnaissanceProtocol = ReconnaissanceRouter()
            
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter

        
        return view

    }
    
    func pushCommentScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [Comments], idReconnaissance: String) {
        let commentView = CommentRouter.createCommentModule(with: items, idReconnaissance: idReconnaissance, isGoalComment: false)

        if let sourceView = view as? UIViewController, let commentVC = commentView as? CommentViewController  {
            sourceView.present(commentVC, animated: true)
          
        }
    }
    
    func pushListeOthersScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [Recepiant]) {
        let othersView = ListeOthersRouter.createListeOthersModule(with: items)
        if let sourceView = view as? UIViewController, let othersVC = othersView as? ListOthersViewController  {
            othersVC.modalPresentationStyle = .overCurrentContext
            othersVC.modalTransitionStyle = .crossDissolve
            sourceView.present(othersVC, animated: true)
          
        }
    }
    func pushListeLikeScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [Recepiant]) {
        let likeView = LikeRecognitionRouter.createLikeRecognitionModule(with: items)
        if let sourceView = view as? UIViewController, let likeVC = likeView as? LikeRecognitionViewController  {
    
            sourceView.present(likeVC, animated: true)
          
        }
    }
    
    func pushAddRecognitionScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [User], isGoal: Bool) {
        let addRecognitionView = AddRecognitionRouter.createAddRecognitionModule(with: items, isGoal: isGoal)

        if let sourceView = view as? UIViewController, let addRecognitionVC = addRecognitionView as? AddRecognitionViewController  {
            sourceView.navigationController?.pushViewController(addRecognitionVC, animated: true)
        }
    }
    
    func pushListePhotoScreen(from view: PresenterToViewReconnaissanceProtocol, with items: [String]) {
        let photoView = PhotoRecognitionRouter.createPhotoRecognitionModule(with: items)
        if let sourceView = view as? UIViewController, let photoVC = photoView as? PhotoRecognitionViewController  {
            sourceView.present(photoVC, animated: true)
        }
    }
    
    static var reconnaissanceStoryboard: UIStoryboard {
        return UIStoryboard(name: "Reconnaissance", bundle: Bundle.main)
    }
    
   
}
