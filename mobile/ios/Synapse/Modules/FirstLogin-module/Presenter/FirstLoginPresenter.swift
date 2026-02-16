//
//  FirstLoginPresenter.swift
//  Synapse
//
//  Created by macbook on 3/7/2022.
//

import Foundation

class FirstLoginPresenter: ViewToPresenterFirstLoginProtocol {
    
    
    var view: PresenterToViewFirstLoginProtocol?
    
    var interactor: PresenterToInteractorFirstLoginProtocol?
    
    var router: PresenterToRouterFirstLoginProtocol?
    
    var code : ResetPassword?
    
    func getCode() -> ResetPassword? {
        return code
    }
    func showloginView() {
        router?.pushloginScreen(from: view!)
    }
    
    func resetPwdApi(_  emailUser: String, genCode: String, newPassword: String, defaultPassword: Bool) {
        view?.showLoading()
        interactor?.resetPwdApi(emailUser: emailUser, genCode: genCode, newPassword: newPassword, defaultPassword: defaultPassword)
    }
}

extension FirstLoginPresenter: InteractorToPresenterFirstLoginProtocol {
    
    func resetPwdSucceeded() {
        view?.hideLoading()
        view?.resetPwdSucceeded()
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}
