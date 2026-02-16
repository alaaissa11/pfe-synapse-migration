//
//  SettingsProtocols.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//
import UIKit

protocol ViewToPresenterSettingsProtocol: AnyObject {
    var view: PresenterToViewSettingsProtocol? { get set }
    var interactor: PresenterToInteractorSettingsProtocol? { get set }
    var router: PresenterToRouterSettingsProtocol? { get set }
    func viewDidLoad()
    func updateStatutUser(_ startMute: String, endMute: String)
}

protocol PresenterToViewSettingsProtocol: AnyObject {
    func reloadData()
    func showError()
    func showLoading()
    func hideLoading()
    func updateStatutUserSucceeded()
}

protocol PresenterToInteractorSettingsProtocol: AnyObject {
    var presenter: InteractorToPresenterSettingsProtocol? {get set}
    func updateStatutUser(startMute: String, endMute: String)
}

protocol InteractorToPresenterSettingsProtocol: AnyObject {
    func onError()
    func updateStatutUserSucceeded()
}

protocol PresenterToRouterSettingsProtocol: AnyObject {
    static func createSettingsModule() -> UIViewController
}
