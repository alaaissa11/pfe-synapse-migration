//
//  AddRecognitionDetailsRouter.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.


import UIKit


class AddRecognitionDetailsRouter: PresenterToRouterAddRecognitionDetailsProtocol {
    static func createAddRecognitionDetailsModule() -> UIViewController {
        
        if let view = AddRecognitionStoryboard.instantiateViewController(withIdentifier: String(describing: AddRecognitionDetailsViewController.self)) as? AddRecognitionDetailsViewController {
            
            let presenter: ViewToPresenterAddRecognitionDetailsProtocol & InteractorToPresenterAddRecognitionDetailsProtocol = AddRecognitionDetailsPresenter()
            let interactor: PresenterToInteractorAddRecognitionDetailsProtocol = AddRecognitionDetailsInteractor()
            let router: PresenterToRouterAddRecognitionDetailsProtocol = AddRecognitionDetailsRouter()
            
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            return view
        }
        return UIViewController()
    }
    
    func pushAddRecognitionConfirmScreen(from view: PresenterToViewAddRecognitionDetailsProtocol, with reconnaissance: AddRecogModel?) {
        let addRecognitionConfirmView = AddRecognitionConfirmRouter.createAddRecognitionConfirmModule()
        
        if let sourceView = view as? UIViewController, let addRecognitionConfirmVC = addRecognitionConfirmView as? AddRecognitionConfirmViewController  {
            addRecognitionConfirmVC.recognitionToAdd = reconnaissance
            sourceView.navigationController?.pushViewController(addRecognitionConfirmVC, animated: true)
        }
    }
    
    static var AddRecognitionStoryboard: UIStoryboard {
        return UIStoryboard(name: "AddRecognition", bundle: Bundle.main)
    }
    
}


