//
//  ProfilRouter.swift
//  Synapse
//
//  Created by macbook on 16/5/2022.
//


import UIKit


class ProfilRouter: PresenterToRouterProfilProtocol {
 


    static func createProfilModule() -> UIViewController {
        
        if let view = profilStoryboard.instantiateViewController(withIdentifier: String(describing: ProfilViewController.self)) as? ProfilViewController {
       
           let presenter: ViewToPresenterProfilProtocol & InteractorToPresenterProfilProtocol = ProfilPresenter()
            let interactor: PresenterToInteractorProfilProtocol = ProfilInteractor()
            let router: PresenterToRouterProfilProtocol = ProfilRouter()
                
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            
            return view
        }
        return UIViewController()    }
  
    

   
    func pushEditProfilScreen(from view: PresenterToViewProfilProtocol) {
        let editProfilView = EditProfilRouter.createEditProfilModule()

        if let sourceView = view as? UIViewController, let editProfilVC = editProfilView as? EditProfilViewController  {
            sourceView.navigationController?.pushViewController(editProfilVC, animated: true)
        }    }
    
    
    func pushGiftShopScreen(from view: PresenterToViewProfilProtocol) {
        let giftShopView = GiftShopRouter.createGiftShopModule()

        if let sourceView = view as? UIViewController, let giftShopVC = giftShopView as? GiftShopViewController  {
            sourceView.navigationController?.pushViewController(giftShopVC, animated: true)
        }
    }
    
    
    static var profilStoryboard: UIStoryboard {
        return UIStoryboard(name: "Profil", bundle: Bundle.main)
    }
    
}


