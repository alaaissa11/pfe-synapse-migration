//
//  RecoverPwdPresenter.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 23/5/2022.
//

import Foundation

class RecoverPasswordPresenter : ViewToPresenterRecoverPasswordProtocol {
    
    var view: PresenterToViewRecoverPasswordProtocol?
    
    var interactor: PresenterToInteractorRecoverPasswordProtocol?
    
    var router: RecoverPwdRouterProtocol?
    
    private var code : Int?
    
    func forgotPassword(with email: String) {
        interactor?.fogotPassword(with: email)
    }
    func showVerificationCodeView(with code: ResetPassword) {
        router?.pushVerificationCodeScreen(from: view!, with: code)
    }
    func showloginView() {
        router?.pushloginScreen(from: view!)
    }
    
    func getCode() -> Int? {
        return code
    }
}

extension RecoverPasswordPresenter : InteractorToPresenterRecoverPasswordProtocol {
    func generateCode(_ code: Int) {
        self.code = code
    }
    func forgotPasswordSucceded() {
        view?.forgotPasswordSucceded()
    }
    func forgotPasswordFailure(error: String) {
        view?.forgotPasswordFailure(error: error)
        view?.hideLoading()
        view?.showError()
    }
}
