//
//  SettingsPresenter.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import Foundation


class SettingsPresenter: ViewToPresenterSettingsProtocol {
    
    var view: PresenterToViewSettingsProtocol?
    var interactor: PresenterToInteractorSettingsProtocol?
    var router: PresenterToRouterSettingsProtocol?
    
    func viewDidLoad() {
        view?.showLoading()
    }
    func updateStatutUser(_ startMute: String, endMute: String){
        interactor?.updateStatutUser(startMute: startMute, endMute: endMute)
    }
}

extension SettingsPresenter: InteractorToPresenterSettingsProtocol {
    func updateStatutUserSucceeded() {
        view?.hideLoading()
        view?.updateStatutUserSucceeded()
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
}
