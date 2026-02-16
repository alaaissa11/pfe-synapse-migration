//
//  AddRecognitionConfirmProtocols.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

protocol ViewToPresenterAddRecognitionConfirmProtocol: AnyObject {
    var view: PresenterToViewAddRecognitionConfirmProtocol? { get set }
    var interactor: PresenterToInteractorAddRecognitionConfirmProtocol? { get set }
    var router: PresenterToRouterAddRecognitionConfirmProtocol? { get set }
  
}

protocol PresenterToViewAddRecognitionConfirmProtocol: AnyObject {

}

protocol PresenterToInteractorAddRecognitionConfirmProtocol: AnyObject {
    var presenter: InteractorToPresenterAddRecognitionConfirmProtocol? {get set}
}

protocol InteractorToPresenterAddRecognitionConfirmProtocol: AnyObject {

}

protocol PresenterToRouterAddRecognitionConfirmProtocol: AnyObject {
    static func createAddRecognitionConfirmModule() -> UIViewController
  


    
}
