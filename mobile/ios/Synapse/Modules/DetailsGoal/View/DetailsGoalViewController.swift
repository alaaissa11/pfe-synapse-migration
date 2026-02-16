//
//  DetailsGoalViewController.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit
import Foundation

protocol DetailsGoalDelegate{
    func didSelect(task: Task?)
}
protocol EndGoalDelegate{
    func confirmation(confirmation: Bool)
    func recompenseDidChange(recompense: Bool)
}

class DetailsGoalViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    var presenter: ViewToPresenterDetailsGoalProtocol?

    var goal: Goal?
    
    var selectedTasks = [Task](){
        didSet{
            tableView.reloadData()
        }
    }
    var list: [UpdateTask] = []
    
    var resultatRecompense: Bool = true
    
    var isManager = false

    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        self.setCustomTitleNavigationBarText(goal?.nom ?? "")
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.updateGoal(notification:)), name: NSNotification.Name("goalUpdated"), object: nil)
    }
    @objc func updateGoal(notification: NSNotification) {
        if let goalId = goal?.id , !goalId.isEmpty{
            presenter?.getGoalBy(id: goalId)
        }
      }
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.sectionDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.sectionDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.titleDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.titleDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.managerTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.managerTableViewCell)
        tableView.register(UINib(nibName: Cells.taskTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.taskTableViewCell)
        tableView.register(UINib(nibName: Cells.saveBtnTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.saveBtnTableViewCell)
        tableView.register(UINib(nibName: Cells.commentDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.commentDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.badgeDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.badgeDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.descriptionGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.descriptionGoalTableViewCell)        
        tableView.register(UINib(nibName: Cells.sectionHomeTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.sectionHomeTableViewCell)
        tableView.register(UINib(nibName: Cells.notificationTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.notificationTableViewCell)
        tableView.register(UINib(nibName: Cells.noDataTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.noDataTableViewCell)
        
        tableView.delegate = self
        tableView.dataSource = self
    }
}

extension DetailsGoalViewController: UITableViewDelegate , UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let nbTasks = goal?.tasks?.count ?? 0
        return section == 5 ? nbTasks : 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.titleDetailsGoalTableViewCell, for: indexPath) as! TitleDetailsGoalTableViewCell
            cell.label.text = goal?.libelle
            return cell
            
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.managerTableViewCell, for: indexPath) as! ManagerTableViewCell
            let user = isManager ? goal?.userRec : goal?.userSender
            cell.label.text = "\(user?.prenom ?? "") \(user?.nom ?? "")"
            return cell
            
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.descriptionGoalTableViewCell, for: indexPath) as! DescriptionGoalTableViewCell
            cell.descriptionLabel.text = goal?.description
            return cell
            
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.managerTableViewCell, for: indexPath) as! ManagerTableViewCell
            let isEmptyNote = (goal?.note ?? "").isEmpty
            cell.label.text =  isEmptyNote ? StringsLinker.DetailsGoals.noNote : goal?.note
            return cell
            
        case 4:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.managerTableViewCell, for: indexPath) as! ManagerTableViewCell
            cell.label.text = goal?.deadLine
            return cell
            
        case 5:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.taskTableViewCell, for: indexPath) as! TaskTableViewCell
            cell.task = goal?.tasks?[indexPath.row]
            cell.isSelectedTask = isManager ? false : selectedTasks.contains(where: {$0.id == goal?.tasks?[indexPath.row].id})
            cell.doneBtn.isEnabled = !isManager
            cell.delegate = self
            return cell
            
        case 6:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.managerTableViewCell, for: indexPath) as! ManagerTableViewCell
            cell.label.text = goal?.points
            return cell
            
        case 7:
            if let comments = goal?.listComment, !comments.isEmpty {
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.notificationTableViewCell, for: indexPath) as! NotificationTableViewCell
                cell.isCommentSection = true
                cell.comments = comments.reversed()
                return cell
            }else{
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.noDataTableViewCell, for: indexPath) as! NoDataTableViewCell
                cell.noDataLabel.text = StringsLinker.DetailsGoals.noComments
                return cell
            }
            
        case 8:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.badgeDetailsGoalTableViewCell, for: indexPath) as! BadgeDetailsGoalTableViewCell
            cell.iconImageView.imageFromUrl(urlString: goal?.badge ?? "")
            cell.iconNameLabel.text = goal?.libelle
            return cell
            
        default :
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.saveBtnTableViewCell, for: indexPath) as! SaveBtnTableViewCell
            let btnTitle = isManager ? StringsLinker.DetailsGoalManagerView.endGoal : StringsLinker.DetailsGoals.detailsGoalsSubmitBtn
            cell.saveBtn.setTitle(btnTitle, for: .normal)
            
            let doneTasks = goal?.tasks?.filter { $0.done == true }
            let isGoalClosed = goal?.isClosed ?? true
            
            if isGoalClosed || (!isManager && doneTasks?.count == goal?.tasks?.count){
                cell.saveBtn.isEnabled = false
            }else{
                let action = isManager ? #selector(endGoalAction(_:)) : #selector(setTasksAction(_:))
                cell.saveBtn.addTarget(self, action:action, for: .touchUpInside)
            }
            return cell
        }
        
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if (section == 1) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = isManager ? StringsLinker.DetailsGoals.detailsGoalsCollab : StringsLinker.DetailsGoals.detailsGoalsManager
            return cell
        }
        if (section == 2) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = StringsLinker.DetailsGoals.description
            return cell
        }
        if (section == 3) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = StringsLinker.DetailsGoals.detailsGoalsNote
            return cell
        }
        if (section == 4) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = StringsLinker.DetailsGoals.date
            return cell
        }
        
        if (section == 5) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = StringsLinker.DetailsGoals.detailsGoalsTasks
            return cell
        }
        
        if (section == 6) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = StringsLinker.DetailsGoals.points
            return cell
        }
        if (section == 7) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionHomeTableViewCell.self)) as! SectionHomeTableViewCell
            cell.setCommentSectionUI()
            cell.seeMoreBtn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
            cell.seeMoreBtn.setTitle(StringsLinker.GeneralButton.seeAllButton, for: .normal)
            return cell
        }
        if (section == 8) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionDetailsGoalTableViewCell.self)) as! SectionDetailsGoalTableViewCell
            cell.label.text = StringsLinker.DetailsGoals.bagde
            return cell
        }
        return nil
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 7 { return goal?.listComment?.isEmpty ?? false ? 50 : 90 }

        if (indexPath.section == 8) {
            return goal?.badge != nil ? 110 : 0
        }else {
            return UITableView.automaticDimension
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return section == 0 || section == 9 ? 0 : 39
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
    @objc func seeMoreAction(_ sender: UIButton) {
        let comments = goal?.listComment?.map{Comments(code: "", libelle: "", comment: $0.description, date: $0.date, writerId: "", nom: "", prenom: $0.userName, pictureUrl: $0.pic)}
        presenter?.showCommentView(with: comments ?? [] ,idReconnaissance: goal?.id ?? "")
    }
    
    @IBAction func endGoalAction(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Goals", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: "EndGoalPopupViewController") as!
        EndGoalPopupViewController
        vc.delegate = self
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
    }
    @IBAction func setTasksAction(_ sender: Any) {
        list = selectedTasks.map { UpdateTask(idTask: $0.id, idObjectif: goal?.id ?? "", statut: true)}
        presenter?.updateTasks(list: list)
        self.tableView.reloadData()
    }
}

extension DetailsGoalViewController: DetailsGoalDelegate{
    
    func didSelect(task: Task?) {
        guard let task = task , !isManager else {
            return
        }
        if let index = selectedTasks.firstIndex(where: { $0.id == task.id}){
            selectedTasks.remove(at: index)
        } else  {
            selectedTasks.append(task)
        }
    }
}

extension DetailsGoalViewController:PresenterToViewDetailsGoalProtocol {
    func updateGoalSucceeded() {
         self.hideHUD()
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func showError() {
        self.hideHUD()
    }
    
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func updateTasksSucceeded() {
        self.view.window?.showToast(toastMessage: StringsLinker.DetailsGoals.detailsGoalsToastTask, duration: 1.1)
        self.navigationController?.popViewController(animated: true)
    }
    
    func updateGoalWith(goal:Goal) {
        self.goal = goal
        tableView.reloadData()
    }
}

extension DetailsGoalViewController: EndGoalDelegate{
    func recompenseDidChange(recompense: Bool) {
        resultatRecompense = recompense
    }
    
    func confirmation(confirmation: Bool) {
        if (confirmation == true){
            presenter?.updateGoal(goal?.id ?? "", recompense: resultatRecompense)
            self.view.window?.showToast(toastMessage: StringsLinker.DetailsGoals.detailsGoalsToastGoal, duration: 1.1)
            self.navigationController?.popViewController(animated: true)
        }
    }
}
