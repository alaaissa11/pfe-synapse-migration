//
//  NotificationRouter.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class NotificationRouter: PresenterToRouterNotificationProtocol {
    
    static func createNotificationModule(with itemsNotif: [Notification]) -> UIViewController {
        
        if let view = notificationStoryboard.instantiateViewController(withIdentifier: String(describing: NotificationViewController.self)) as? NotificationViewController {
            let presenter: ViewToPresenterNotificationProtocol = NotificationPresenter()
            let router: PresenterToRouterNotificationProtocol = NotificationRouter()
            
            view.presenter = presenter
            presenter.router = router
            presenter.itemsNotif = itemsNotif
            return view
        }
        return UIViewController()
    }
    
    static var notificationStoryboard: UIStoryboard {
        return UIStoryboard(name: "Notification", bundle: Bundle.main)
    }
}


