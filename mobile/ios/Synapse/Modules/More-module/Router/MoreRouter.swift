//
//  MoreRouter.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

class MoreRouter: PresenterToRouterMoreProtocol {
    
    static func createMoreModule() -> UIViewController {
        if let view = moreStoryboard.instantiateViewController(withIdentifier: String(describing: MoreViewController.self)) as? MoreViewController {
            
            let presenter: ViewToPresenterMoreProtocol = MorePresenter()
            let router: PresenterToRouterMoreProtocol = MoreRouter()
            
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            return view
        }
        return UIViewController()
    }
    
    func pushSettingsScreen(from view: PresenterToViewMoreProtocol) {
        let settingsView = SettingsRouter.createSettingsModule()
        
        if let sourceView = view as? UIViewController, let settingsVC = settingsView as? SettingsViewController  {
            sourceView.navigationController?.pushViewController(settingsVC, animated: true)
        }
    }
    
    func pushGiftShopScreen(from view: PresenterToViewMoreProtocol) {
        let giftShopView = GiftShopRouter.createGiftShopModule()
        
        if let sourceView = view as? UIViewController, let giftShopVC = giftShopView as? GiftShopViewController  {
            sourceView.navigationController?.pushViewController(giftShopVC, animated: true)
        }
    }
    
    func pushGoalsManagerScreen(from view: PresenterToViewMoreProtocol) {
        let goalView = ManagerGoalsRouter.createManagerGoalsModule()
        
        if let sourceView = view as? UIViewController, let goalVC = goalView as? ManagerGoalsViewController  {
            sourceView.navigationController?.pushViewController(goalVC, animated: true)
        }
    }
    
    func pushGoalsScreen(from view: PresenterToViewMoreProtocol) {
        let goalView = GoalsRouter.createGoalsModule()
        
        if let sourceView = view as? UIViewController, let goalVC = goalView as? GoalsViewController  {
            sourceView.navigationController?.pushViewController(goalVC, animated: true)
        }
    }
    
    func pushloginScreen(from view: PresenterToViewMoreProtocol) {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = windowScene.delegate as? SceneDelegate
        else {
            return
        }
        let loginView = LoginRouter.createLoginModule()
        sceneDelegate.window?.rootViewController = loginView
    }
    
    static var moreStoryboard: UIStoryboard {
        return UIStoryboard(name: "More", bundle: Bundle.main)
    }
}
