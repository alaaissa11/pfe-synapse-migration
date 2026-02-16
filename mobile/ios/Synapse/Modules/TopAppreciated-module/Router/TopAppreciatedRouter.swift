//
//  TopAppreciatedRouter.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit


class TopAppreciatedRouter: PresenterToRouterTopAppreciatedProtocol {
 
  
 
    static func createTopAppreciatedModule() -> UIViewController {
        
       let view = leadboardStoryboard.instantiateViewController(withIdentifier: String(describing: TopAppreciatedViewController.self)) as! TopAppreciatedViewController
        let presenter: ViewToPresenterTopAppreciatedProtocol & InteractorToPresenterTopAppreciatedProtocol = TopAppreciatedPresenter()
        let interactor: PresenterToInteractorTopAppreciatedProtocol = TopAppreciatedInteractor()
        let router: PresenterToRouterTopAppreciatedProtocol = TopAppreciatedRouter()
            
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view
    }
    



    static var leadboardStoryboard: UIStoryboard {
    return UIStoryboard(name: "Leadboard", bundle: Bundle.main)
        
    }
}


