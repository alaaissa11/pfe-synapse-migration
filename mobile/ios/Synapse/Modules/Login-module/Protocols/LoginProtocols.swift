

import UIKit

protocol ViewToPresenterLoginProtocol: AnyObject {
    var view: PresenterToViewLoginProtocol? { get set }
    var interactor: PresenterToInteractorLoginProtocol? { get set }
    var router: PresenterToRouterLoginProtocol? { get set }
    func login(_ email: String, password: String)
    func showRecoverPwdView()
    func showResetPwdView(with code: ResetPassword)
    func showCompanyView(with company: [Company])
    func viewDidLoad()
}

protocol PresenterToViewLoginProtocol: AnyObject {
    func loginSucceeded()
    func loginFailure(error: String)
    func showError()
    func showLoading()
    func hideLoading()
}

protocol PresenterToInteractorLoginProtocol: AnyObject {
    var presenter: InteractorToPresenterLoginProtocol? {get set}
    func login(_ email: String, password: String)
}

protocol InteractorToPresenterLoginProtocol: AnyObject {
    func loginSucceeded()
    func loginFailure(error: String)
}

protocol PresenterToRouterLoginProtocol: AnyObject {
    static func createLoginModule() -> UIViewController
    func pushRecoverPwdScreen(from view: PresenterToViewLoginProtocol)
    func pushResetPwdScreen(from view: PresenterToViewLoginProtocol, with code: ResetPassword)
    func pushCompanyScreen(from view: PresenterToViewLoginProtocol, with company : [Company])
}


