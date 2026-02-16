//
//  GoalsRouter.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit


class GoalsRouter: PresenterToRouterGoalsProtocol {

    static func createGoalsModule() -> UIViewController {
        
        let view = goalsStoryboard.instantiateViewController(withIdentifier: String(describing: GoalsViewController.self)) as! GoalsViewController
        let presenter: ViewToPresenterGoalsProtocol & InteractorToPresenterGoalsProtocol = GoalsPresenter()
        let interactor: PresenterToInteractorGoalsProtocol = GoalsInteractor()
        let router: PresenterToRouterGoalsProtocol = GoalsRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view
    }
    
    func pushMyDetailsGoalScreen(from view: PresenterToViewGoalsProtocol, with goal: Goal) {
        let detailsGoalView = DetailsGoalRouter.createDetailsGoalModule(fromManager: SessionManager.shared.connectedUser?.function?.responsabilityLevel != 2)
        
        if let sourceView = view as? UIViewController, let detailsGoalVC = detailsGoalView as? DetailsGoalViewController  {
            detailsGoalVC.goal = goal
            sourceView.navigationController?.pushViewController(detailsGoalVC, animated: true)
        }
        
    }
    
    static var goalsStoryboard: UIStoryboard {
        return UIStoryboard(name: "Goals", bundle: Bundle.main)
    }
    
}
