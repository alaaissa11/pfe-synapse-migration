//
//  ProfilRecognitionRouter.swift
//  Synapse
//
//  Created by macbook on 5/7/2022.
//

import UIKit


class ProfilRecognitionRouter: PresenterToRouterProfilRecognitionProtocol {
 
    
    static func createProfilRecognitionModule(with collab: User) -> UIViewController {
        
          let view = AddRecognitionStoryboard.instantiateViewController(withIdentifier: String(describing: ProfilPopUpViewController.self)) as! ProfilPopUpViewController
           let presenter: ViewToPresenterProfilRecognitionProtocol & InteractorToPresenterProfilRecognitionProtocol = ProfilRecognitionPresenter()
           let interactor: PresenterToInteractorProfilRecognitionProtocol = ProfilRecognitionInteractor()
           let router: PresenterToRouterProfilRecognitionProtocol = ProfilRecognitionRouter()
               
           view.presenter = presenter
           presenter.view = view
           presenter.router = router
           presenter.interactor = interactor
           interactor.presenter = presenter
           presenter.collab = collab
           
           return view


    }
   
    
    static var AddRecognitionStoryboard: UIStoryboard {
        return UIStoryboard(name: "AddRecognition", bundle: Bundle.main)
    }
    
}

