//
//  SetGoalRouter.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit


class SetGoalRouter: PresenterToRouterSetGoalProtocol {
    
    
    static func createSetGoalModule(with selectedUser: User, itemsSkill: [Skill]) -> UIViewController {
        
        let view = goalsStoryboard.instantiateViewController(withIdentifier: String(describing: SetGoalViewController.self)) as! SetGoalViewController
        let presenter: ViewToPresenterSetGoalProtocol & InteractorToPresenterSetGoalProtocol = SetGoalPresenter()
        let interactor: PresenterToInteractorSetGoalProtocol = SetGoalInteractor()
        let router: PresenterToRouterSetGoalProtocol = SetGoalRouter()
        
        view.presenter = presenter
        presenter.view = view
        presenter.itemsSkill = itemsSkill
        presenter.selectedUser = selectedUser
        presenter.router = router
        presenter.interactor = interactor
        interactor.presenter = presenter
        
        return view
        
    }
    
    static var goalsStoryboard: UIStoryboard {
        return UIStoryboard(name: "Goals", bundle: Bundle.main)
    }
}
