//
//  AddRecognitionConfirmPresenter.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import Foundation



class AddRecognitionConfirmPresenter: ViewToPresenterAddRecognitionConfirmProtocol {
    
    
    var view: PresenterToViewAddRecognitionConfirmProtocol?
    
    var interactor: PresenterToInteractorAddRecognitionConfirmProtocol?
    
    var router: PresenterToRouterAddRecognitionConfirmProtocol?
    
}

extension AddRecognitionConfirmPresenter: InteractorToPresenterAddRecognitionConfirmProtocol {
 
    
}
