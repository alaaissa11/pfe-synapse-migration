//
//  LeadboardRouter.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit


class LeadboardRouter: PresenterToRouterLeadboardProtocol {
    
   
    static func createLeadboardModule() -> UIViewController {
        
        if let view = leadboardStoryboard.instantiateViewController(withIdentifier: String(describing: LeadboardViewController.self)) as? LeadboardViewController {
       
           let presenter: ViewToPresenterLeadboardProtocol & InteractorToPresenterLeadboardProtocol = LeadboardPresenter()
            let interactor: PresenterToInteractorLeadboardProtocol = LeadboardInteractor()
            let router: PresenterToRouterLeadboardProtocol = LeadboardRouter()
                
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            
            return view
        }
        return UIViewController()    }
  
    
    
    func pushTopGenerousScreen(from view: PresenterToViewLeadboardProtocol) {
        let topGenerousView = TopGenerousRouter.createTopGenerousModule()

        if let sourceView = view as? UIViewController, let topGenerousVC = topGenerousView as? TopGenerousViewController  {
            sourceView.navigationController?.pushViewController(topGenerousVC, animated: true)
        }
    }
    
    func pushTopAppreciatedScreen(from view: PresenterToViewLeadboardProtocol) {
        let topAppreciatedView = TopAppreciatedRouter.createTopAppreciatedModule()

        if let sourceView = view as? UIViewController, let topAppreciatedVC = topAppreciatedView as? TopAppreciatedViewController  {
            sourceView.navigationController?.pushViewController(topAppreciatedVC, animated: true)
        }
    }
    
 
    
    static var leadboardStoryboard: UIStoryboard {
        return UIStoryboard(name: "Leadboard", bundle: Bundle.main)
    }
    
}


