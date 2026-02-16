//
//  SetGoalViewController.swift
//  Synapse
//
//  Created by macbook on 31/5/2022.
//

import UIKit

protocol DatePickerDelgate {
    func datePicked (title : String)
}

protocol SetGoalDelegate: AnyObject{
    func didSelectSkills(skill: Skill, select: Bool )
    func didSelectTask(tasks: [Task])
    func didSelectBadge(badge: Bool)
    func commentDidChange(text: String)
    func titleDidChange(text: String)
}

class SetGoalViewController: UIViewController {
    var presenter: ViewToPresenterSetGoalProtocol?
    var datePicker: UIDatePicker!
    var datePickerConstraints = [NSLayoutConstraint]()
    var blurEffectView: UIView!
    var delegate : DatePickerDelgate?
    
    @IBOutlet weak var tableView: UITableView!
    
    
    var tasks = [Task](){
        didSet{
            tableView.reloadData()
        }
    }
    var selectedTasks = [Task](){
        didSet{
            tableView.reloadData()
        }
    }
    
    var dueDate : String  = ""
    var selected: Bool = false
    var selectedSkills: Skill?
    var selectedTasksPointsSum: Int = 0
    var selectedTasksIDs: [String] = []
    var selectedBadge: Bool = false
    var selectedDate: String = ""
    var deadlineDate: String = ""
    var goalTitle: String = ""
    var comment: String = ""
    
    var hasValidGoalTitle = false
    var hasValidDate = true
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.SetGoal.setGoalTitle)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.sectionDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.sectionDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.titleDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.titleDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.dueDateTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.dueDateTableViewCell)
        tableView.register(UINib(nibName: Cells.saveBtnTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.saveBtnTableViewCell)
        tableView.register(UINib(nibName: Cells.commentDetailsGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.commentDetailsGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.skillTableViewCell , bundle: nil), forCellReuseIdentifier: Cells.skillTableViewCell)
        tableView.register(UINib(nibName: Cells.badgeSwitcherTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.badgeSwitcherTableViewCell)
        tableView.register(UINib(nibName: Cells.adedNoteTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.adedNoteTableViewCell)
        tableView.register(UINib(nibName:Cells.titleSetGoalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.titleSetGoalTableViewCell)
        tableView.register(UINib(nibName: Cells.detaisSkillTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.detaisSkillTableViewCell)
        tableView.register(UINib(nibName: Cells.skillTasksTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.skillTasksTableViewCell)
        tableView.register(UINib(nibName: Cells.pointsTotalTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.pointsTotalTableViewCell)
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
        
    }
    
    
    func setupUIDAatePicker(){
        datePicker = UIDatePicker()
        datePicker?.date = Date()
        datePicker.datePickerMode = .date
        datePicker?.locale = .current
        datePicker.layer.backgroundColor = UIColor.white.cgColor
        datePicker.layer.cornerRadius = 8
        datePicker.tintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
        datePicker.dropShadow(color: UIColor.shadowGrayColor)
        if #available(iOS 14.0, *) {
            datePicker?.preferredDatePickerStyle = .inline
        } else {
            // Fallback on earlier versions
        }
        datePicker.minimumDate = Date()
        addDatePickerToSubview()
        
    }
    
    @objc func showDatePicker() {
        setupUIDAatePicker()
        datePicker?.addTarget(self, action: #selector(dateSet(_:)), for: .valueChanged)
    }
    
    func addDatePickerToSubview() {
        guard let datePicker = datePicker else { return }
        // Give the background Blur Effect
        let blurEffect = UIBlurEffect(style: UIBlurEffect.Style.regular)
        blurEffectView = UIVisualEffectView(effect: blurEffect)
        blurEffectView.frame = self.view.bounds
        blurEffectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.view.addSubview(blurEffectView)
        self.view.addSubview(datePicker)
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        centerDatePicker()
        view.bringSubviewToFront(datePicker)
    }
    
    func centerDatePicker() {
        guard let datePicker = datePicker else { return }
        datePicker.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        datePicker.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
    }
    
    @objc func dateSet(_ sender: UIDatePicker){
        blurEffectView.removeFromSuperview()
        datePicker.removeFromSuperview()
        let dateFormatter: DateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MM-dd-yyyy"
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .none
        selectedDate = dateFormatter.string(from: sender.date)
        delegate?.datePicked(title: selectedDate)
        deadlineDate = dateFormatter.string(from: sender.date)
        
    }
    
    @IBAction func addGoalAction(_ sender: Any) {
        if hasValidGoalTitle  && hasValidDate {
            if (selectedTasks.count > 0){
                presenter?.setGoal(SessionManager.shared.connectedUser?.userID ?? "", note: comment, nom: goalTitle, points: String(selectedTasksPointsSum), comment: "", deadLine: deadlineDate, badge: selectedBadge, isClosed: false, userId: presenter?.selectedUser?.userID ?? "", taskIds: selectedTasksIDs)
            }else {
                self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.SetGoal.setGoalErrorTask)
            }
        }else {
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.errorMessage.missingFieldsError)
        }
    }
    
}

extension SetGoalViewController: UITableViewDelegate , UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 6
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 1 && selected ? 4 : 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
            
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.titleSetGoalTableViewCell, for: indexPath) as! titleSetGoalTableViewCell
            cell.textField.placeholder = StringsLinker.SetGoal.setGoalNameGoal
            cell.textField.tag = 901
            cell.textField.delegate = self
            cell.delegate = self
            
            return cell
            
        case 1 :
            switch indexPath.row {
            case 0 :
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.skillTableViewCell, for: indexPath) as! SkillTableViewCell
                cell.skill = presenter?.itemsSkill ?? []
                cell.delegate = self
                return cell
            case 1 :
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.detaisSkillTableViewCell, for: indexPath) as! DetaisSkillTableViewCell
                cell.descriptionLabel.text = selectedSkills?.description
                return cell
            case 2 :
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.skillTasksTableViewCell, for: indexPath) as! SkillTasksTableViewCell
                cell.tasks = selectedSkills?.tasks ?? []
                cell.delegate = self
                return cell
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.pointsTotalTableViewCell, for: indexPath) as! PointsTotalTableViewCell
                cell.pointsLabel.text = String(selectedTasksPointsSum)
                return cell
            }
            
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.dueDateTableViewCell, for: indexPath) as! DueDateTableViewCell
            cell.btn.addTarget(self, action: #selector(showDatePicker), for: .touchUpInside)
            cell.textField.tag = 902
            cell.textField.delegate = self
            delegate = cell
            return cell
        case 3:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.adedNoteTableViewCell, for: indexPath) as! AdedNoteTableViewCell
            cell.delegate = self
            return cell
            
        case 4 :
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.badgeSwitcherTableViewCell, for: indexPath) as! BadgeSwitcherTableViewCell
            cell.badgeName.text = selectedSkills?.titre
            cell.delegate = self
            return cell
            
        default :
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.saveBtnTableViewCell, for: indexPath) as! SaveBtnTableViewCell
            cell.saveBtn.setTitle(StringsLinker.GeneralButton.ConfirmButton , for: .normal)
            cell.saveBtn.addTarget(self, action: #selector(addGoalAction(_:)), for: .touchUpInside)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 1 :
            if (indexPath.row == 0) && ((presenter?.numberOfItemsSkill ?? 0 ) == 0){
                return 10
            }else if  (indexPath.row == 2){
                return CGFloat((selectedSkills?.tasks?.count ?? 0) * 100) + 60
            }
        default : return UITableView.automaticDimension
        }
        return UITableView.automaticDimension
    }
    
}

extension SetGoalViewController: PresenterToViewSetGoalProtocol {
    func reloadTasks() {
        let indexPathRow:Int = 2
        let indexPosition = IndexPath(row: indexPathRow, section: 2)
        tableView.reloadRows(at: [indexPosition], with: .none)
    }
    
    func addGoalSucceeded() {
        self.hideHUD()
        self.view.window?.showToast(toastMessage: StringsLinker.SetGoal.setGoalToast, duration: 1.1)
        self.tableView.reloadData()
        self.navigationController?.popViewControllers(viewsToPop: 2)
    }
    
    func reloadSkill() {
        //        selectedTasks.removeAll()
        //        let indexPathRow:Int = 0
        //        let indexPosition = IndexPath(row: indexPathRow, section: 2)
        //        tableView.reloadRows(at: [indexPosition], with: .none)
        //        let indexPathRow1:Int = 1
        //        let indexPosition1 = IndexPath(row: indexPathRow1, section: 2)
        //        tableView.reloadRows(at: [indexPosition1], with: .none)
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
    
}

extension SetGoalViewController: SetGoalDelegate{
    func titleDidChange(text: String) {
        goalTitle = text
    }
    
    func commentDidChange(text: String) {
        comment = text
    }
    
    func didSelectBadge(badge: Bool) {
        selectedBadge = badge
    }
    
    func didSelectTask(tasks: [Task]) {
        selectedTasks = tasks
        selectedTasksIDs = selectedTasks.map { $0.id ?? ""}
        selectedTasksPointsSum = selectedTasks.reduce(0) { $0 + (Int($1.points ?? "") ?? 0) }
    }
    
    func didSelectSkills(skill: Skill, select: Bool) {
        selectedSkills = skill
        selected = select
        selectedTasksPointsSum = 0
        selectedTasks.removeAll()
        tableView.reloadData()
    }
    
}


extension SetGoalViewController: UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch textField.tag {
        case 901 :
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? titleSetGoalTableViewCell {
                if textField.text == "" || textField.text == nil {
                    hasValidGoalTitle = false
                    textField.setErrorTextField()
                    cell.errorName.isHidden = false
                    cell.errorName.text = StringsLinker.SetGoal.setGoalErrorName
                    
                } else {
                    hasValidGoalTitle = true
                    textField.setTextField()
                    goalTitle = textField.text ?? ""
                    cell.errorName.isHidden = true
                }
            }
        case 902 :
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 2)) as? DueDateTableViewCell {
                if textField.text == "" || textField.text == nil {
                    hasValidDate = false
                    cell.errorDate.isHidden = false
                    textField.setErrorTextField()
                    cell.errorDate.text = StringsLinker.SetGoal.setGoalErrorDate
                    
                } else {
                    hasValidDate = true
                    cell.errorDate.isHidden = true
                    textField.setTextField()
                    deadlineDate = textField.text ?? ""
                    
                }
            }
        default:
            print("error")
        }
    }
}
