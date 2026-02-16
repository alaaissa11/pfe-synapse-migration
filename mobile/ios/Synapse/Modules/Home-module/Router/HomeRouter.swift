//
//  HomeRouter.swift
//  Synapse
//
//  Created by macbook on 17/5/2022.
//

import UIKit


class HomeRouter: PresenterToRouterHomeProtocol {
 

    static func createHomeModule() -> UIViewController {
        
        if let view = homeStoryboard.instantiateViewController(withIdentifier: String(describing: HomeViewController.self)) as? HomeViewController {
       
           let presenter: ViewToPresenterHomeProtocol & InteractorToPresenterHomeProtocol = HomePresenter()
            let interactor: PresenterToInteractorHomeProtocol = HomeInteractor()
            let router: PresenterToRouterHomeProtocol = HomeRouter()
                
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            
            return view
        }
        return UIViewController()    }
  
    
    func pushAddRecognitionScreen(from view: PresenterToViewHomeProtocol, with items: [User], isGoal: Bool) {
        let addRecognitionView = AddRecognitionRouter.createAddRecognitionModule(with: items, isGoal: isGoal)

        if let sourceView = view as? UIViewController, let addRecognitionVC = addRecognitionView as? AddRecognitionViewController  {
            sourceView.navigationController?.pushViewController(addRecognitionVC, animated: true)
        }
        
    }
    
    func pushNotificationsScreen(from view: PresenterToViewHomeProtocol, with itemsNotif: [Notification]) {
        let notificationView = NotificationRouter.createNotificationModule(with: itemsNotif)

        if let sourceView = view as? UIViewController, let notificationVC = notificationView as? NotificationViewController  {
            sourceView.navigationController?.pushViewController(notificationVC, animated: true)
        }
    }
    
    func pushRecognitionsScreen(from view: PresenterToViewHomeProtocol) {
        let recognitionsView = ReconnaissanceRouter.createReconnaissanceModule()

        if let sourceView = view as? UIViewController, let recognitionsVC = recognitionsView as? ReconnaissancesViewController {
            recognitionsVC.isFromHome = true
            sourceView.navigationController?.pushViewController(recognitionsVC, animated: true)
        }
    }
    
    func pushGoalsScreen(from view: PresenterToViewHomeProtocol) {
        let goalsView = GoalsRouter.createGoalsModule()

        if let sourceView = view as? UIViewController, let goalsVC = goalsView as? GoalsViewController  {
            sourceView.navigationController?.pushViewController(goalsVC, animated: true)
        }
    }
    
    func pushGoalsManagerScreen(from view: PresenterToViewHomeProtocol) {
        let goalsView = ManagerGoalsRouter.createManagerGoalsModule()
        if let sourceView = view as? UIViewController, let goalsVC = goalsView as? ManagerGoalsViewController  {
            sourceView.navigationController?.pushViewController(goalsVC, animated: true)
        }

    }

    func pushProfilScreen(from view: PresenterToViewHomeProtocol) {
        let profilView = ProfilRouter.createProfilModule()

        if let sourceView = view as? UIViewController, let profilVC = profilView as? ProfilViewController  {
            sourceView.navigationController?.pushViewController(profilVC, animated: true)
        }
    }
    
    func pushSetGoalScreen(from view: PresenterToViewHomeProtocol, with items: [User], isGoal: Bool) {
        let setGoalView = AddRecognitionRouter.createAddRecognitionModule(with: items, isGoal: isGoal)
        if let sourceView = view as? UIViewController, let setGoalVC = setGoalView as? AddRecognitionViewController  {
            sourceView.navigationController?.pushViewController(setGoalVC, animated: true)
        }
    }
    
    func pushHistoryScreen(from view: PresenterToViewHomeProtocol) {
        let historyView = HistoryRouter.createHistoryModule()

        if let sourceView = view as? UIViewController, let historyVC = historyView as? HistoryViewController  {
            sourceView.navigationController?.pushViewController(historyVC, animated: true)
        }    }
    
 
    
    static var homeStoryboard: UIStoryboard {
        return UIStoryboard(name: "Home", bundle: Bundle.main)
    }
    
}


