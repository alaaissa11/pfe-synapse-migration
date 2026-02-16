//
//  LikeRecognitionRouter.swift
//  Synapse
//
//  Created by macbook on 25/7/2022.
//

import UIKit


class LikeRecognitionRouter: PresenterToRouterLikeRecognitionProtocol {
    
    static func createLikeRecognitionModule(with items: [Recepiant]) -> UIViewController {
        
        let view = reconnaissanceStoryboard.instantiateViewController(withIdentifier: String(describing: LikeRecognitionViewController.self)) as! LikeRecognitionViewController
        let presenter: ViewToPresenterLikeRecognitionProtocol = LikeRecognitionPresenter()
        
        view.presenter = presenter
        presenter.items = items
        
        return view
        
    }
    
    static var reconnaissanceStoryboard: UIStoryboard {
        return UIStoryboard(name: "Reconnaissance", bundle: Bundle.main)
    }
    
}
