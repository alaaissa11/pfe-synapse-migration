//
//  GoalsViewController.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit
import Alamofire


class GoalsViewController: UIViewController {
    
    var presenter: ViewToPresenterGoalsProtocol?
    
    @IBOutlet weak var myGoalsLabel: UILabel!
    @IBOutlet weak var doneBtn: UIButton!
    @IBOutlet weak var allBtn: UIButton!
    @IBOutlet weak var inProgressBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupUI()
        allBtn.setSelected()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.GoalsView.goalsTitle)
        presenter?.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(self.methodOfReceivedMyGoals(notification:)), name: NSNotification.Name("MyGoals"), object: nil)

    }
    
    @objc func methodOfReceivedMyGoals(notification: NSNotification) {
        presenter?.viewDidLoad()
      }
    
    
    func setupUI(){
        allBtn.roundCorners(.allCorners, radius: 4)
        doneBtn.roundCorners(.allCorners, radius: 4)
        inProgressBtn.roundCorners(.allCorners, radius: 4)
        myGoalsLabel.text = StringsLinker.GoalsView.goalsMyGoals
        allBtn.setTitle(StringsLinker.GoalsView.goalsAll, for: .normal)
        doneBtn.setTitle(StringsLinker.GoalsView.goalsDone, for: .normal)
        inProgressBtn.setTitle(StringsLinker.GoalsView.goalsInProgress, for: .normal)

    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.goalsTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.goalsTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
    }
    
    @IBAction func buttonAllTapped(sender: AnyObject) {
        allBtn.setSelected()
        doneBtn.setUnselected()
        inProgressBtn.setUnselected()
        presenter?.getFilterItemsMyGoals(type: GoalFilterType.all)
        tableView.reloadData()
    }
    
    @IBAction func buttonDoneTapped(sender: AnyObject) {
        doneBtn.setSelected()
        allBtn.setUnselected()
        inProgressBtn.setUnselected()
        presenter?.getFilterItemsMyGoals(type: GoalFilterType.done)
        tableView.reloadData()
    }
    
    @IBAction func buttonInProgressTapped(sender: AnyObject) {
        inProgressBtn.setSelected()
        doneBtn.setUnselected()
        allBtn.setUnselected()
        presenter?.getFilterItemsMyGoals(type: GoalFilterType.inProgress)
        tableView.reloadData()
    }
}


extension GoalsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItemsGoals ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.goalsTableViewCell, for: indexPath) as! GoalsTableViewCell
        cell.goal = presenter?.itemGoal(at: indexPath.row)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let goal = presenter?.itemGoal(at: indexPath.row) {
            presenter?.showMyDetailsGoalView(with: goal)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}
extension GoalsViewController: PresenterToViewGoalsProtocol {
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


