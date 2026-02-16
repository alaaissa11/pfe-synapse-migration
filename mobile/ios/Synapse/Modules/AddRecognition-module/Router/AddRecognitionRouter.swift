//
//  AddRecognitionRouter.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//


import UIKit


class AddRecognitionRouter: PresenterToRouterAddRecognitionProtocol {

    static func createAddRecognitionModule(with items: [User], isGoal: Bool) -> UIViewController {
        
        if let view = AddRecognitionStoryboard.instantiateViewController(withIdentifier: String(describing: AddRecognitionViewController.self)) as? AddRecognitionViewController {
       
           let presenter: ViewToPresenterAddRecognitionProtocol & InteractorToPresenterAddRecognitionProtocol = AddRecognitionPresenter()
            let interactor: PresenterToInteractorAddRecognitionProtocol = AddRecognitionInteractor()
            let router: PresenterToRouterAddRecognitionProtocol = AddRecognitionRouter()
                
            view.presenter = presenter
            presenter.view = view
            presenter.router = router
            presenter.items = items
            presenter.isGoal = isGoal
            presenter.interactor = interactor
            interactor.presenter = presenter
            
            
            return view
        }
        return UIViewController()    }
  

    func pushAddRecognitionDetailsScreen(from view: PresenterToViewAddRecognitionProtocol, with selectedUsers: [User]) {
        let addRecognitionDetailsView = AddRecognitionDetailsRouter.createAddRecognitionDetailsModule()

        if let sourceView = view as? UIViewController, let addRecognitionDetailsVC = addRecognitionDetailsView as? AddRecognitionDetailsViewController  {
            addRecognitionDetailsVC.recognitionToAdd = AddRecogModel(selectedUsers: selectedUsers, selectedType: nil, points: 0, comment: "", isVisible: false)
            sourceView.navigationController?.pushViewController(addRecognitionDetailsVC, animated: true)
        }
        
    }
    
    func pushProfilRecognitionScreen(from view: PresenterToViewAddRecognitionProtocol, with collab: User) {
        let profilRecognitionView = ProfilRecognitionRouter.createProfilRecognitionModule(with: collab)
        if let sourceView = view as? UIViewController, let profilRecognitionVC = profilRecognitionView as? ProfilPopUpViewController  {
         
            profilRecognitionVC.modalPresentationStyle = .overCurrentContext
            profilRecognitionVC.modalTransitionStyle = .crossDissolve

            sourceView.present(profilRecognitionVC, animated: true)
            
        }
    }
    
    func pushSetGoalScreen(from view: PresenterToViewAddRecognitionProtocol, with selectedUser: User, itemsSkill: [Skill]) {
        let setGoalView = SetGoalRouter.createSetGoalModule(with: selectedUser, itemsSkill: itemsSkill)

        if let sourceView = view as? UIViewController, let setGoalVC = setGoalView as? SetGoalViewController  {
            sourceView.navigationController?.pushViewController(setGoalVC, animated: true)
        }
    }
    

     
    static var AddRecognitionStoryboard: UIStoryboard {
        return UIStoryboard(name: "AddRecognition", bundle: Bundle.main)
    }
    
}


