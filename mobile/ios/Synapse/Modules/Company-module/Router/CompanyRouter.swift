//
//  CompanyRouter.swift
//  Synapse
//
//  Created by macbook on 28/7/2022.
//

import UIKit


class CompanyRouter: PresenterToRouterCompanyProtocol {
    
    static func createCompanyModule(with items: [Company]) -> UIViewController {
        
        let view = reconnaissanceStoryboard.instantiateViewController(withIdentifier: String(describing: CompanyViewController.self)) as! CompanyViewController
        let presenter: ViewToPresenterCompanyProtocol = CompanyPresenter()
        let router: PresenterToRouterCompanyProtocol = CompanyRouter()
        
        view.presenter = presenter
        presenter.router = router
        presenter.items = items
        
        return view
    }
    static var reconnaissanceStoryboard: UIStoryboard {
        return UIStoryboard(name: "Login", bundle: Bundle.main)
    }
    
}
