//
//  ListeOthersRouter.swift
//  Synapse
//
//  Created by macbook on 19/7/2022.
//

import UIKit


class ListeOthersRouter {
    
    static func createListeOthersModule(with items: [Recepiant]) -> UIViewController {
        let view = reconnaissanceStoryboard.instantiateViewController(withIdentifier: String(describing: ListOthersViewController.self)) as! ListOthersViewController
        let presenter: ViewToPresenterListeOthersProtocol = ListeOthersPresenter()
        
        view.presenter = presenter
        presenter.items = items
        return view
    }
    
    static var reconnaissanceStoryboard: UIStoryboard {
        return UIStoryboard(name: "Reconnaissance", bundle: Bundle.main)
    }
}
