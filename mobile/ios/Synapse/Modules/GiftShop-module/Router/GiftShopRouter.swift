//
//  GiftShopRouter.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit


class GiftShopRouter: PresenterToRouterGiftShopProtocol {
 
  
 
    static func createGiftShopModule() -> UIViewController {
        
       let view = giftShopStoryboard.instantiateViewController(withIdentifier: String(describing: GiftShopViewController.self)) as! GiftShopViewController
        let presenter: ViewToPresenterGiftShopProtocol & InteractorToPresenterGiftShopProtocol = GiftShopPresenter()
        let interactor: PresenterToInteractorGiftShopProtocol = GiftShopInteractor()
        let router: PresenterToRouterGiftShopProtocol = GiftShopRouter()
            
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view

    }
    
    static var giftShopStoryboard: UIStoryboard {
        return UIStoryboard(name: "GiftShop", bundle: Bundle.main)
    }
    
}
