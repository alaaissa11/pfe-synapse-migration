import UIKit


class VerificationCodeRouter: PresenterToRouterVerificationCodeProtocol {
    
    static func createVerificationCodeModule(with code: ResetPassword) -> UIViewController {
        let viewController = loginStoryboard.instantiateViewController(withIdentifier: String(describing: VerificationCodeViewController.self))
        if let view = viewController as? VerificationCodeViewController {
            
            let presenter: ViewToPresenterVerificationCodeProtocol = VerificationCodePresenter()
            let router: PresenterToRouterVerificationCodeProtocol = VerificationCodeRouter()
            
            view.presenter = presenter
            presenter.router = router
            presenter.code = code
            return viewController
        }
        return UIViewController()
    }
    
    func pushResetPwdScreen(from view: PresenterToViewVerificationCodeProtocol,with code: ResetPassword) {
        let resetPwdView = FirstLoginRouter.createFirstLoginModule(with: code)
        
        if let sourceView = view as? UIViewController, let resetPwdVC = resetPwdView as? FirstLoginViewController  {
            sourceView.navigationController?.pushViewController(resetPwdVC, animated: true)
        }
    }
    
    func pushloginScreen(from view: PresenterToViewVerificationCodeProtocol) {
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
