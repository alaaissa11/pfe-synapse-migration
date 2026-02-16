//
//  TopGenerousRouter.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit


class TopGenerousRouter: PresenterToRouterTopGenerousProtocol {
 
  
 
    static func createTopGenerousModule() -> UIViewController {
        
       let view = leadboardStoryboard.instantiateViewController(withIdentifier: String(describing: TopGenerousViewController.self)) as! TopGenerousViewController
        let presenter: ViewToPresenterTopGenerousProtocol & InteractorToPresenterTopGenerousProtocol = TopGenerousPresenter()
        let interactor: PresenterToInteractorTopGenerousProtocol = TopGenerousInteractor()
        let router: PresenterToRouterTopGenerousProtocol = TopGenerousRouter()
            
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
