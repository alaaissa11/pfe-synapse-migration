//
//  ManagerGoalsViewController.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit
import Alamofire
import FirebaseCoreInternal

protocol ManagerGoalsDelegate{
    func didSelect(filter: GoalFilterType, isForTeam: Bool)
    func didSelectGoal(goal: Goal)
}

class ManagerGoalsViewController: UIViewController {
    
    var presenter: ViewToPresenterManagerGoalsProtocol?
    var pressed : Bool = false
    
    
    var teamGoals = [Goal]()
    
    var collabIds : [String] = []
    var collabGoals : [[Goal]] = []
    
    var teamGoalsDic = [String:[Goal]](){
        didSet{
            let sortedDic = teamGoalsDic.sorted(by: { $0.value.first!.userRec?.prenom!.capitalized ?? "" < $1.value.first!.userRec?.prenom!.capitalized ?? "" })
            collabIds = Array(sortedDic.map({ $0.key }))
            collabGoals = Array(sortedDic.map({ $0.value }))
            tableView.reloadData()
        }
    }
    var selectedIndex: Int?{
        didSet{
            tableView.reloadData()
        }
    }
    
    var teamGoalsFilter: GoalFilterType = .inProgress
    var goalsFilter: GoalFilterType = .inProgress
    
    @IBOutlet weak var tableView: UITableView!
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.GoalsView.goalsTitle)
        
        let btn1 = UIButton(type: .custom)
        btn1.setImage(UIImage(named: "plus"), for: .normal)
        btn1.backgroundColor = UIColor.deepGreen
        btn1.roundCorners(.allCorners, radius: 6)
        btn1.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        btn1.addTarget(self, action: #selector(setGoalAction(_:)), for: .touchUpInside)
        let item1 = UIBarButtonItem(customView: btn1)
        self.navigationItem.setRightBarButton(item1, animated: true)
        presenter?.viewDidLoad()
        presenter?.setGoalViewDidload()
        selectedIndex = -1
        tableView.reloadData()


    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedMyGoals(notification:)), name: NSNotification.Name("MyGoals"), object: nil)

    }
    
    @objc func methodOfReceivedMyGoals(notification: NSNotification) {
        updateTeamGoals()
    }
    
    @IBAction func tappedVerif(_ sender: Any, index: Int) {
        pressed = !pressed
        tableView.reloadData()
        
    }
    
    
    
    func setupTableView(){
        
        tableView.register(UINib(nibName: Cells.sectionManagerGoalsTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.sectionManagerGoalsTableViewCell)
        tableView.register(UINib(nibName: Cells.teamTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.teamTableViewCell)
        tableView.register(UINib(nibName: Cells.goalsTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.goalsTableViewCell)
        tableView.register(UINib(nibName: Cells.filtrageButonsTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.filtrageButonsTableViewCell)
        tableView.register(UINib(nibName: Cells.listeGoalsTeamTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.listeGoalsTeamTableViewCell)
        tableView.register(UINib(nibName: Cells.secondFiltrageTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.secondFiltrageTableViewCell)
        
        tableView.delegate = self
        tableView.dataSource = self
        
    }
    
    @IBAction func setGoalAction(_ sender: Any) {
        presenter?.showSetGoalView(with: presenter?.getAllItemsTeam() ?? [], isGoal: true)
    }
    @objc func didTapBtn(_ sender: UIButton) {
        if sender.tag < 150 {
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? FiltrageButonsTableViewCell {
                if sender.tag == 100 {
                    teamGoalsFilter = .all
                } else if sender.tag == 101 {
                    teamGoalsFilter = .done
                } else if sender.tag == 102 {
                    teamGoalsFilter = .inProgress
                }
                cell.selectedFilter = teamGoalsFilter
                updateTeamGoals()
                
            }
        } else {
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 1)) as? SecondFiltrageTableViewCell {
                if sender.tag == 200 {
                    goalsFilter = .all
                } else if sender.tag == 201 {
                    goalsFilter = .done
                } else if sender.tag == 202 {
                    goalsFilter = .inProgress
                }
                cell.selectedFilter = goalsFilter
                updateGoals()
            }
        }
    }
    
    func updateTeamGoals(){
        teamGoals = presenter?.getAllItemsGoalsTeam() ?? []
        if teamGoalsFilter == .done {
            
            teamGoals = teamGoals.filter { goal in
                return goal.isClosed ?? false
            }
        } else if teamGoalsFilter == .inProgress {
            teamGoals = teamGoals.filter { goal in
                return !(goal.isClosed ?? false)
            }
        }
        teamGoalsDic = Dictionary(grouping: teamGoals, by: { $0.userRec?.id ?? "" })
        
    }
    func updateGoals(){
        presenter?.getFilterItemsMyGoals(type: goalsFilter)
    }
}


extension ManagerGoalsViewController: UITableViewDelegate, UITableViewDataSource {
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (section == 0){
            return collabIds.count+1
        }
        else {
            return (presenter?.numberOfItemsGoals ?? 0 )+1
            
        }
        
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        switch indexPath.section {
        case 0 :
            if indexPath.row == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.filtrageButonsTableViewCell, for: indexPath) as! FiltrageButonsTableViewCell
                cell.allBtn.tag = 100
                cell.doneBtn.tag = 101
                cell.inProgressBtn.tag = 102
                cell.selectedFilter = teamGoalsFilter
                cell.allBtn.addTarget(self, action: #selector(didTapBtn(_:)), for: .touchUpInside)
                cell.doneBtn.addTarget(self, action: #selector(didTapBtn(_:)), for: .touchUpInside)
                cell.inProgressBtn.addTarget(self, action: #selector(didTapBtn(_:)), for: .touchUpInside)
                return cell
            } else {
                let collab = collabGoals[indexPath.row - 1]
                if (indexPath.row == selectedIndex){
                    let cell = tableView.dequeueReusableCell(withIdentifier: Cells.listeGoalsTeamTableViewCell, for: indexPath) as! ListeGoalsTeamTableViewCell
                    cell.delegate = self
                    cell.goals = collab
                    return cell
                } else {
                    let cell = tableView.dequeueReusableCell(withIdentifier: Cells.teamTableViewCell, for: indexPath) as! TeamTableViewCell
                    cell.goal = collab.first!
                    return cell
                }
            }
        default :
            switch indexPath.row {
            case 0 :
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.secondFiltrageTableViewCell, for: indexPath) as! SecondFiltrageTableViewCell
                cell.allBtn.tag = 200
                cell.doneBtn.tag = 201
                cell.inProgressBtn.tag = 202
                cell.selectedFilter = goalsFilter
                cell.allBtn.addTarget(self, action: #selector(didTapBtn(_:)), for: .touchUpInside)
                cell.doneBtn.addTarget(self, action: #selector(didTapBtn(_:)), for: .touchUpInside)
                cell.inProgressBtn.addTarget(self, action: #selector(didTapBtn(_:)), for: .touchUpInside)
                return cell
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: Cells.goalsTableViewCell, for: indexPath) as! GoalsTableViewCell
                if indexPath.row > 0 {
                    cell.goal = presenter?.itemGoal(at: indexPath.row-1)
                }
                return cell
            }
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if (indexPath.section == 1){
            if indexPath.row != 0, let goal = presenter?.itemGoal(at: indexPath.row-1){
                presenter?.showDetailsGoalView(with: goal)
            }
        }
        if selectedIndex != indexPath.row{
            selectedIndex = indexPath.row
        } else {
            selectedIndex = nil
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionManagerGoalsTableViewCell.self)) as! SectionManagerGoalsTableViewCell
        
        let goalsMyTeam = StringsLinker.GoalsView.goalsMyTeam
        let goalsMyGoals = StringsLinker.GoalsView.goalsMyGoals
        
        cell.label.text = section == 0 ? goalsMyTeam : goalsMyGoals
        
        return cell
    }
    
    
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 39
        
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}

extension ManagerGoalsViewController: PresenterToViewManagerGoalsProtocol {
    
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
        updateTeamGoals()
        updateGoals()
    }
}

extension ManagerGoalsViewController: ManagerGoalsDelegate{
    func didSelectGoal(goal: Goal) {
        presenter?.showTeamDetailsGoalView(with: goal)
    }
    
    func didSelect(filter: GoalFilterType, isForTeam: Bool) {
        
    }
}

