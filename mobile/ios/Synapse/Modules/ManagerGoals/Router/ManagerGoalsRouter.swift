//
//  ManagerGoalsRouter.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit


class ManagerGoalsRouter: PresenterToRouterManagerGoalsProtocol {
    
    static func createManagerGoalsModule() -> UIViewController {
        
        let view = goalsStoryboard.instantiateViewController(withIdentifier: String(describing: ManagerGoalsViewController.self)) as! ManagerGoalsViewController
        let presenter: ViewToPresenterManagerGoalsProtocol & InteractorToPresenterManagerGoalsProtocol = ManagerGoalsPresenter()
        let interactor: PresenterToInteractorManagerGoalsProtocol = ManagerGoalsInteractor()
        let router: PresenterToRouterManagerGoalsProtocol = ManagerGoalsRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view
        
    }
    func pushDetailsGoalScreen(from view: PresenterToViewManagerGoalsProtocol, with goal: Goal) {
        let detailsGoalView = DetailsGoalRouter.createDetailsGoalModule(fromManager: false)
        
        if let sourceView = view as? UIViewController, let detailsGoalVC = detailsGoalView as? DetailsGoalViewController  {
            detailsGoalVC.goal = goal
            sourceView.navigationController?.pushViewController(detailsGoalVC, animated: true)
        }
    }
    func pushTeamDetailsGoalScreen(from view: PresenterToViewManagerGoalsProtocol, with goal: Goal) {
        let teamDetailsGoalView = DetailsGoalRouter.createDetailsGoalModule(fromManager: true)
        
        if let sourceView = view as? UIViewController, let detailsGoalVC = teamDetailsGoalView as? DetailsGoalViewController  {
            detailsGoalVC.goal = goal
            detailsGoalVC.isManager = true
            sourceView.navigationController?.pushViewController(detailsGoalVC, animated: true)
        }
    }
    func pushSetGoalScreen(from view: PresenterToViewManagerGoalsProtocol, with items: [User], isGoal: Bool ) {
        let setGoalView = AddRecognitionRouter.createAddRecognitionModule(with: items, isGoal: isGoal)
        if let sourceView = view as? UIViewController, let setGoalVC = setGoalView as? AddRecognitionViewController  {
            sourceView.navigationController?.pushViewController(setGoalVC, animated: true)
        }
    }
 
    
    
    static var goalsStoryboard: UIStoryboard {
        return UIStoryboard(name: "Goals", bundle: Bundle.main)
    }
    
}
