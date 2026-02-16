//
//  AddRecognitionViewController.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit
import Alamofire

protocol AddRecognitionDelegate {
    func searchTextDidChange(with text: String?)
    func didResetTapped()
    func didSelect(collab: User?)
    func didSelectCollab(collab: User?)
    
}

class AddRecognitionViewController: UIViewController  {
    
    
    var presenter: ViewToPresenterAddRecognitionProtocol?
    
    @IBOutlet weak var continueBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    var isGoal = false
    var allUsers = [User](){
        didSet{
            usersToShow = allUsers
        }
    }
    
    var usersToShow = [User]() {
        didSet{
            UIView.performWithoutAnimation {
                self.tableView.beginUpdates()
                if presenter?.isGoal == false {
                    tableView.reloadSections(IndexSet(integer: 3), with: .none)
                }else {
                    tableView.reloadSections(IndexSet(integer: 1), with: .none)
                }
                self.tableView.endUpdates()
            }
        }
    }
    
    var selectedUser: User?
    var selectedUsers = [User](){
        didSet{
            tableView.reloadData()
        }
    }
    
    var isResetOn = false {
        didSet{
            if isResetOn{
                tableView.reloadSections(IndexSet(integer: 2), with: .none)
            }
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        isGoal = presenter?.isGoal ?? false
        setupTableView()
        continueBtn.addTarget(self, action: #selector(continueAction(_:)), for: .touchUpInside)
        continueBtn.setTitle(StringsLinker.GeneralButton.ContinueButton, for: .normal)
        continueBtn.roundCorners(.allCorners, radius: 8)
        allUsers = presenter?.items?.filter{$0.userID != SessionManager.shared.connectedUser?.userID} ?? []
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        presenter?.viewDidLoad()
        tableView.allowsMultipleSelection = !isGoal
        let title = isGoal ? StringsLinker.SetGoal.setGoalTitle : StringsLinker.TabBarView.tabRecognition
        self.setCustomTitleNavigationBarText(title)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: "SectionRecognitionTableViewCell", bundle: nil), forCellReuseIdentifier: "SectionRecognitionTableViewCell")
        tableView.register(UINib(nibName: "TitleAddRecognitionTableViewCell", bundle: nil), forCellReuseIdentifier: "TitleAddRecognitionTableViewCell")
        tableView.register(UINib(nibName: "RecentlyRecognizedTableViewCell", bundle: nil), forCellReuseIdentifier: "RecentlyRecognizedTableViewCell")
        tableView.register(UINib(nibName: "SearchCollabTableViewCell", bundle: nil), forCellReuseIdentifier: "SearchCollabTableViewCell")
        
        tableView.register(UINib(nibName: "CollaborateurTableViewCell", bundle: nil), forCellReuseIdentifier: "CollaborateurTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
        
    }
    
    @IBAction func backAction(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func continueAction(_ sender: Any) {
        if isGoal == false {
            if selectedUsers.count > 0 {
                presenter?.showAddRecognitionDetailsView(with: selectedUsers)
            }else{
                let alertController = UIAlertController(title: "Oups!", message: StringsLinker.AddRecognitionView.addRecognitionErrorPeer, preferredStyle: .alert)
                let cancelAction = UIAlertAction(title: "OK", style: .cancel)
                alertController.addAction(cancelAction)
                self.present(alertController, animated: true, completion: nil)
            }
        }else{
            if let userSelect = selectedUser  {
                presenter?.showSetGoalView(with: userSelect, itemsSkill: presenter?.getAllItemsSkill() ?? [])
            }else{
                let alertController = UIAlertController(title: "Oups!", message: StringsLinker.SetGoal.setGoalErrorCollab, preferredStyle: .alert)
                let cancelAction = UIAlertAction(title: "OK", style: .cancel)
                alertController.addAction(cancelAction)
                self.present(alertController, animated: true, completion: nil)
            }
        }
    }
}



extension AddRecognitionViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        if isGoal == false {
            return 4
        }
        else{
            return 2
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isGoal == false {
            if (section == 0){
                return 1
            }
            if (section == 1){
                return 1
            } else if section == 2 {
                return 2
            } else {
                return usersToShow.count
            }
        }else{
            if (section == 0){
                return 2
            }else {
                return usersToShow.count
                
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if isGoal == false {
            switch indexPath.section {
            case 0 :
                let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: TitleAddRecognitionTableViewCell.self)) as! TitleAddRecognitionTableViewCell
                cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionTitle
                
                return cell
            case 1 :
                let cell = tableView.dequeueReusableCell(withIdentifier: "RecentlyRecognizedTableViewCell", for: indexPath) as! RecentlyRecognizedTableViewCell
                cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionRecent
                cell.recentlyRecognized = presenter?.getAllItemsRecently() ?? []
                return cell
            case 2:
                switch indexPath.row{
                case 0:
                    let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionRecognitionTableViewCell.self)) as! SectionRecognitionTableViewCell
                    cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionChoosePeer
                    cell.resetBtn.isHidden = false
                    cell.resetBtn.setTitle(StringsLinker.AddRecognitionView.addRecognitionReset, for: .normal)
                    cell.delegate = self
                    return cell
                case 1:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "SearchCollabTableViewCell", for: indexPath) as! SearchCollabTableViewCell
                    cell.delegate = self
                    cell.isResetOn = self.isResetOn
                    return cell
                default:
                    return UITableViewCell()
                }
                
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: "CollaborateurTableViewCell", for: indexPath) as! CollaborateurTableViewCell
                cell.collab = usersToShow[indexPath.row]
                cell.isSelectedCollab = selectedUsers.contains(where: {$0.userID == usersToShow[indexPath.row].userID})
                cell.delegate = self
                return cell
            }
        }else {
            switch indexPath.section {
            case 0 :
                switch indexPath.row {
                case 0 :
                    let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: TitleAddRecognitionTableViewCell.self)) as! TitleAddRecognitionTableViewCell
                    cell.titleLabel.text = StringsLinker.SetGoal.setGoalSelectCollab
                    
                    return cell
                default:
                    let cell = tableView.dequeueReusableCell(withIdentifier: "SearchCollabTableViewCell", for: indexPath) as! SearchCollabTableViewCell
                    cell.delegate = self
                    return cell
                }
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: "CollaborateurTableViewCell", for: indexPath) as! CollaborateurTableViewCell
                cell.collab = usersToShow[indexPath.row]
                cell.isSelectedCollab = usersToShow[indexPath.row].userID == selectedUser?.userID
                cell.profilBtn.setTitle("recommend", for: .normal)
                cell.delegate = self
                return cell
            }
            
        }
    }
    
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if isGoal == false {
            if (indexPath.section == 1) && (presenter?.numberOfItemsRecently ?? 0 == 0) {
                return 0
            }else if (indexPath.section == 1) && (presenter?.numberOfItemsRecently ?? 0  > 0) {
                return 155
            }else{
                return UITableView.automaticDimension
            }
        }else {
            return UITableView.automaticDimension
        }
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let sectionIndex = presenter?.isGoal ?? false ? 1 : 3
        
        guard indexPath.section == sectionIndex else {return}
        
        guard let userID = usersToShow[indexPath.row].userID else { return }
        
        selectedUser = usersToShow[indexPath.row]
        
        if let index = selectedUsers.firstIndex(where: { $0.userID == userID}){
            selectedUsers.remove(at: index)
        } else {
            selectedUsers.append(usersToShow[indexPath.row])
        }
    }
    
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        return .leastNormalMagnitude
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}


extension AddRecognitionViewController: PresenterToViewAddRecognitionProtocol {
    
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func showError() {
        self.hideHUD()
    }
    
}

extension AddRecognitionViewController: AddRecognitionDelegate{
    func didSelectCollab(collab: User?) {
        if isGoal == false {
            if let collaborateur = collab {
                selectedUsers.append(collaborateur)
                presenter?.showAddRecognitionDetailsView(with: selectedUsers)
            }
        }else {
            if let collaborateur = collab {
                selectedUser = collaborateur
                if let selectUser = selectedUser {
                    presenter?.showSetGoalView(with: selectUser, itemsSkill: presenter?.getAllItemsSkill() ?? [])
                }
            }
            
        }
    }
    
    func didSelect(collab: User?) {
        if isGoal == false {
            if let collaborateur = collab {
                presenter?.showProfilRecognitionView(with: collaborateur)
            }
        }
    }
    
    func searchTextDidChange(with text: String?) {
        if let text = text, text != "" {
            isResetOn = false
            usersToShow = allUsers.filter({ user in
                let userName = (user.nom?.lowercased() ?? "") + " " + (user.prenom?.lowercased() ?? "")
                return userName.contains(text.lowercased())
            }) 
            
        } else {
            usersToShow = allUsers
        }
    }
    
    func didResetTapped() {
        usersToShow = allUsers
        isResetOn = true
    }
}
