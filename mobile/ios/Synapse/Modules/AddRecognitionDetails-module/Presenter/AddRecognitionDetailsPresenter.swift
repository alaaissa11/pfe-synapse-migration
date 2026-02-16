//
//  AddRecognitionDetailsDetailsPresenter.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import Foundation
import UIKit


class AddRecognitionDetailsPresenter: ViewToPresenterAddRecognitionDetailsProtocol {
    
    var view: PresenterToViewAddRecognitionDetailsProtocol?
    
    var interactor: PresenterToInteractorAddRecognitionDetailsProtocol?
    
    var router: PresenterToRouterAddRecognitionDetailsProtocol?
    
    func showAddRecognitionConfirmView(with reconnaissance: AddRecogModel?) {
        router?.pushAddRecognitionConfirmScreen(from: view!, with: reconnaissance)
    }
    func addRecognition(with files: [UIImage], recognitionToAdd : AddRecogModel?) {
        interactor?.addRecognition(with: files, recognitionToAdd: recognitionToAdd)
    }
    func getReconnaissanceTypes() {
        interactor?.getReconnaissanceTypes()
    }
}

extension AddRecognitionDetailsPresenter: InteractorToPresenterAddRecognitionDetailsProtocol {
    func addRecognitionSucceeded() {
        self.view?.addRecognitionSucceeded()
    }
    func didRetrieveTypes(_ types: [RecognitionType]) {
        self.view?.didRetrieveTypes(types)
    }
    func onError() {
        view?.showError()
    }
}
