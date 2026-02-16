//
//  FirstLoginProtocols.swift
//  Synapse
//
//  Created by macbook on 3/7/2022.
//

import UIKit

protocol ViewToPresenterFirstLoginProtocol: AnyObject {
    var view: PresenterToViewFirstLoginProtocol? { get set }
    var interactor: PresenterToInteractorFirstLoginProtocol? { get set }
    var router: PresenterToRouterFirstLoginProtocol? { get set }
    var code : ResetPassword? { get set }
    func getCode() -> ResetPassword?
    func showloginView()
    func resetPwdApi(_  emailUser: String, genCode: String, newPassword: String, defaultPassword: Bool)
}

protocol PresenterToViewFirstLoginProtocol: AnyObject {
    func showError()
    func showLoading()
    func hideLoading()
    func resetPwdSucceeded()
}

protocol PresenterToInteractorFirstLoginProtocol: AnyObject {
    var presenter: InteractorToPresenterFirstLoginProtocol? {get set}
    func resetPwdApi(emailUser: String, genCode: String, newPassword: String, defaultPassword: Bool)
}

protocol InteractorToPresenterFirstLoginProtocol: AnyObject {
    func onError()
    func resetPwdSucceeded()
}

protocol PresenterToRouterFirstLoginProtocol: AnyObject {
    static func createFirstLoginModule(with code: ResetPassword) -> UIViewController
    func pushloginScreen(from view: PresenterToViewFirstLoginProtocol)
}

