//
//  AddRecognitionDetailsProtocols.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit

protocol ViewToPresenterAddRecognitionDetailsProtocol: AnyObject {
    var view: PresenterToViewAddRecognitionDetailsProtocol? { get set }
    var interactor: PresenterToInteractorAddRecognitionDetailsProtocol? { get set }
    var router: PresenterToRouterAddRecognitionDetailsProtocol? { get set }
    func showAddRecognitionConfirmView(with reconnaissance: AddRecogModel?)
    func addRecognition(with files: [UIImage], recognitionToAdd : AddRecogModel?)
    func getReconnaissanceTypes()
}

protocol PresenterToViewAddRecognitionDetailsProtocol: AnyObject {
    func addRecognitionSucceeded()
    func didRetrieveTypes(_ types:[RecognitionType])
    func showError()
}

protocol PresenterToInteractorAddRecognitionDetailsProtocol: AnyObject {
    var presenter: InteractorToPresenterAddRecognitionDetailsProtocol? {get set}
    func addRecognition(with files: [UIImage], recognitionToAdd : AddRecogModel?)
    func getReconnaissanceTypes()
}

protocol InteractorToPresenterAddRecognitionDetailsProtocol: AnyObject {
    func addRecognitionSucceeded()
    func didRetrieveTypes(_ types:[RecognitionType])
    func onError()
}

protocol PresenterToRouterAddRecognitionDetailsProtocol: AnyObject {
    static func createAddRecognitionDetailsModule() -> UIViewController
    func pushAddRecognitionConfirmScreen(from view: PresenterToViewAddRecognitionDetailsProtocol, with reconnaissance: AddRecogModel?)
}



