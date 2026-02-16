//
//  HistoryRouter.swift
//  Synapse
//
//  Created by macbook on 6/6/2022.
//

import UIKit


class HistoryRouter: PresenterToRouterHistoryProtocol {
    
   
    static func createHistoryModule() -> UIViewController {
        
        if let view = historyStoryboard.instantiateViewController(withIdentifier: String(describing: HistoryViewController.self)) as? HistoryViewController {
       
           let presenter: ViewToPresenterHistoryProtocol & InteractorToPresenterHistoryProtocol = HistoryPresenter()
            let interactor: PresenterToInteractorHistoryProtocol = HistoryInteractor()
            let router: PresenterToRouterHistoryProtocol = HistoryRouter()
                
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            
            return view
        }
        return UIViewController()    }
  

    
    static var historyStoryboard: UIStoryboard {
        return UIStoryboard(name: "History", bundle: Bundle.main)
    }
    
}


