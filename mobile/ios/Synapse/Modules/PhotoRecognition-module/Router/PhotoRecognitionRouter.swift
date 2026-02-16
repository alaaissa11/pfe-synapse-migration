//
//  PhotoRecognitionRouter.swift
//  Synapse
//
//  Created by macbook on 9/8/2022.
//

import UIKit


class PhotoRecognitionRouter: PresenterToRouterPhotoRecognitionProtocol {
    
    static func createPhotoRecognitionModule(with items: [String]) -> UIViewController {
        
        let view = reconnaissanceStoryboard.instantiateViewController(withIdentifier: String(describing: PhotoRecognitionViewController.self)) as! PhotoRecognitionViewController
        let presenter: ViewToPresenterPhotoRecognitionProtocol = PhotoRecognitionPresenter()
        
        view.presenter = presenter
        presenter.items = items
        return view
    }
    static var reconnaissanceStoryboard: UIStoryboard {
        return UIStoryboard(name: "Reconnaissance", bundle: Bundle.main)
    }
    
}
