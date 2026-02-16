//
//  LoginPresenter.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import Foundation


class LoginPresenter: ViewToPresenterLoginProtocol {
    
    
    var view: PresenterToViewLoginProtocol?
    
    var interactor: PresenterToInteractorLoginProtocol?
    
    var router: PresenterToRouterLoginProtocol?
    
    func login(_ email: String, password: String) {
        interactor?.login(email, password: password)
    }
    func showRecoverPwdView() {
        router?.pushRecoverPwdScreen(from: view!)
    }
    func showResetPwdView(with code: ResetPassword) {
        router?.pushResetPwdScreen(from: view!, with: code)
    }
    func showCompanyView(with company: [Company]) {
        router?.pushCompanyScreen(from: view!, with: company)
    }
    func viewDidLoad() {
        view?.showLoading()
    }
    
}

extension LoginPresenter: InteractorToPresenterLoginProtocol {
    func loginSucceeded() {
        view?.hideLoading()
        view?.loginSucceeded()
    }
    
    func loginFailure(error: String) {
        view?.loginFailure(error: error)
        view?.hideLoading()
        view?.showError()
    }
    
    
}
