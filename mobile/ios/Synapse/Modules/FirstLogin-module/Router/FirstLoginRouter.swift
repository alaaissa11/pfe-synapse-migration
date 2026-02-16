//
//  FirstLoginRouter.swift
//  Synapse
//
//  Created by macbook on 3/7/2022.
//

import UIKit

class FirstLoginRouter: PresenterToRouterFirstLoginProtocol {
    
    static func createFirstLoginModule(with code: ResetPassword) -> UIViewController {
        
        let view = FirstLoginStoryboard.instantiateViewController(withIdentifier: String(describing: FirstLoginViewController.self)) as! FirstLoginViewController
        let presenter: ViewToPresenterFirstLoginProtocol & InteractorToPresenterFirstLoginProtocol = FirstLoginPresenter()
        let interactor: PresenterToInteractorFirstLoginProtocol = FirstLoginInteractor()
        let router: PresenterToRouterFirstLoginProtocol = FirstLoginRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        presenter.code = code
        
        return view
    }
    
    func pushloginScreen(from view: PresenterToViewFirstLoginProtocol) {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = windowScene.delegate as? SceneDelegate
        else {
            return
        }
        let loginView = LoginRouter.createLoginModule()
        sceneDelegate.window?.rootViewController = loginView
    }
    
    static var FirstLoginStoryboard: UIStoryboard {
        return UIStoryboard(name: "Login", bundle: Bundle.main)
    }
}
