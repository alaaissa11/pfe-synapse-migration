//
//  AddRecognitionConfirmRouter.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit


class AddRecognitionConfirmRouter: PresenterToRouterAddRecognitionConfirmProtocol {
 
 
    static func createAddRecognitionConfirmModule() -> UIViewController {
        
        if let view = AddRecognitionStoryboard.instantiateViewController(withIdentifier: String(describing: AddRecognitionConfirmViewController.self)) as? AddRecognitionConfirmViewController {
       
           let presenter: ViewToPresenterAddRecognitionConfirmProtocol & InteractorToPresenterAddRecognitionConfirmProtocol = AddRecognitionConfirmPresenter()
            let interactor: PresenterToInteractorAddRecognitionConfirmProtocol = AddRecognitionConfirmInteractor()
            let router: PresenterToRouterAddRecognitionConfirmProtocol = AddRecognitionConfirmRouter()
                
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            
            return view
        }
        return UIViewController()    }
  



 
    
    static var AddRecognitionStoryboard: UIStoryboard {
        return UIStoryboard(name: "AddRecognition", bundle: Bundle.main)
    }
    
}


