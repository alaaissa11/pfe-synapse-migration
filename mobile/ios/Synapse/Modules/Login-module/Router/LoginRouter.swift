//
//  LoginRouter.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import UIKit

class LoginRouter: PresenterToRouterLoginProtocol {
    
    static func createLoginModule() -> UIViewController {
        let view = loginStoryboard.instantiateViewController(withIdentifier: String(describing: LoginViewController.self)) as! LoginViewController
        let navigationController = UINavigationController.init(rootViewController: view)
        let presenter: ViewToPresenterLoginProtocol & InteractorToPresenterLoginProtocol = LoginPresenter()
        let interactor: PresenterToInteractorLoginProtocol = LoginInteractor()
        let router: PresenterToRouterLoginProtocol = LoginRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return navigationController
    }
    
    func pushRecoverPwdScreen(from view: PresenterToViewLoginProtocol) {
        let recoverPwdView = RecoverPwdRouter.createRecoverPwdModule()
        
        if let sourceView = view as? UIViewController, let recoverPwdVC = recoverPwdView as? RecoverPasswordViewController  {
            sourceView.navigationController?.pushViewController(recoverPwdVC, animated: true)
        }
    }
    
    func pushResetPwdScreen(from view: PresenterToViewLoginProtocol, with code: ResetPassword) {
        let resetPwdView = FirstLoginRouter.createFirstLoginModule(with: code)
        if let sourceView = view as? UIViewController, let resetPwdVC = resetPwdView as? FirstLoginViewController  {
            sourceView.navigationController?.pushViewController(resetPwdVC, animated: true)
        }
    }
    
    func pushCompanyScreen(from view: PresenterToViewLoginProtocol, with company: [Company]) {
        let companyView = CompanyRouter.createCompanyModule(with: company)
        if let sourceView = view as? UIViewController, let companyVC = companyView as? CompanyViewController  {
            sourceView.navigationController?.pushViewController(companyVC, animated: true)
        }
    }
    
    static var loginStoryboard: UIStoryboard {
        return UIStoryboard(name: "Login", bundle: Bundle.main)
    }
    
    
}
