//
//  RecoverPwdProtocols.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import UIKit


protocol ViewToPresenterRecoverPasswordProtocol: AnyObject {
    var view: PresenterToViewRecoverPasswordProtocol? { get set }
    var interactor: PresenterToInteractorRecoverPasswordProtocol? { get set }
    var router: RecoverPwdRouterProtocol? { get set }
    func forgotPassword(with email: String)
    func showVerificationCodeView(with code: ResetPassword)
    func getCode() -> Int?
    func showloginView()
}

protocol PresenterToViewRecoverPasswordProtocol: AnyObject {
    func showError()
    func showLoading()
    func hideLoading()
    func forgotPasswordSucceded()
    func forgotPasswordFailure(error: String)
}

protocol PresenterToInteractorRecoverPasswordProtocol: AnyObject {
    var presenter: InteractorToPresenterRecoverPasswordProtocol? {get set}
    func fogotPassword(with email: String)
}

protocol InteractorToPresenterRecoverPasswordProtocol: AnyObject {
    func generateCode(_ code : Int)
    func forgotPasswordSucceded()
    func forgotPasswordFailure(error: String)
}

protocol RecoverPwdRouterProtocol: AnyObject {
    static func createRecoverPwdModule() -> UIViewController
    func pushVerificationCodeScreen(from view: PresenterToViewRecoverPasswordProtocol, with code: ResetPassword)
    func pushloginScreen(from view: PresenterToViewRecoverPasswordProtocol)
}
