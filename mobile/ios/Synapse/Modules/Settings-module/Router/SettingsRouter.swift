//
//  SettingsRouter.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class SettingsRouter: PresenterToRouterSettingsProtocol {
    
    static func createSettingsModule() -> UIViewController {
        
        if let view = settingsStoryboard.instantiateViewController(withIdentifier: String(describing: SettingsViewController.self)) as? SettingsViewController {
            
            let presenter: ViewToPresenterSettingsProtocol & InteractorToPresenterSettingsProtocol = SettingsPresenter()
            let interactor: PresenterToInteractorSettingsProtocol = SettingsInteractor()
            let router: PresenterToRouterSettingsProtocol = SettingsRouter()
            
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            return view
        }
        return UIViewController()
    }
    
    static var settingsStoryboard: UIStoryboard {
        return UIStoryboard(name: "Settings", bundle: Bundle.main)
    }
}


