//
//  EditProfilRouter.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//


import UIKit


class EditProfilRouter: PresenterToRouterEditProfilProtocol {
    
    
    static func createEditProfilModule() -> UIViewController {
        
        if let view = profilStoryboard.instantiateViewController(withIdentifier: String(describing: EditProfilViewController.self)) as? EditProfilViewController {
            
            let presenter: ViewToPresenterEditProfilProtocol & InteractorToPresenterEditProfilProtocol = EditProfilPresenter()
            let interactor: PresenterToInteractorEditProfilProtocol = EditProfilInteractor()
            let router: PresenterToRouterEditProfilProtocol = EditProfilRouter()
            
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            return view
        }
        return UIViewController()
    }

    static var profilStoryboard: UIStoryboard {
        return UIStoryboard(name: "Profil", bundle: Bundle.main)
    }
    
}


