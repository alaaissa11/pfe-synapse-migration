//
//  RecoverPwdRouter.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import UIKit

class RecoverPwdRouter: RecoverPwdRouterProtocol {
    
    static func createRecoverPwdModule() -> UIViewController {
        let viewController = loginStoryboard.instantiateViewController(withIdentifier: String(describing: RecoverPasswordViewController.self))
        if let view = viewController as? RecoverPasswordViewController {
            
            let presenter: ViewToPresenterRecoverPasswordProtocol & InteractorToPresenterRecoverPasswordProtocol = RecoverPasswordPresenter()
            let interactor: PresenterToInteractorRecoverPasswordProtocol = RecoverPwdInteractor()
            let router: RecoverPwdRouterProtocol = RecoverPwdRouter()
            
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            return viewController
        }
        return UIViewController()
    }
    
    func pushVerificationCodeScreen(from view: PresenterToViewRecoverPasswordProtocol, with code: ResetPassword) {
        let verificationView = VerificationCodeRouter.createVerificationCodeModule(with: code)
        
        if let sourceView = view as? UIViewController, let verificationVC = verificationView as? VerificationCodeViewController  {
            sourceView.navigationController?.pushViewController(verificationVC, animated: true)
        }
    }
    
    func pushloginScreen(from view: PresenterToViewRecoverPasswordProtocol) {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = windowScene.delegate as? SceneDelegate
        else {
            return
        }
        let loginView = LoginRouter.createLoginModule()
        sceneDelegate.window?.rootViewController = loginView
    }
    
    static var loginStoryboard: UIStoryboard {
        return UIStoryboard(name: "Login", bundle: Bundle.main)
    }
}
