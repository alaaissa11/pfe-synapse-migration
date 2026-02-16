//
//  ListeGoalsTeamTableViewCell.swift
//  Synapse
//
//  Created by macbook on 26/5/2022.
//

import UIKit

class ListeGoalsTeamTableViewCell: UITableViewCell {
    
    var delegate: ManagerGoalsDelegate?
    
    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var functionLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    
    var goals : [Goal]! {
        didSet {
            updateLabels()
            tableView.reloadData()
        }
    }
    func updateLabels(){
        if let goal = goals.first {
            userNameLabel.text = "\(goal.userRec?.prenom ?? "") \(goal.userRec?.nom ?? "")"
            functionLabel.text = goal.userRec?.function ?? ""
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        setupTableView()
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.goalTeamTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.goalTeamTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
}


extension ListeGoalsTeamTableViewCell: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return goals.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.goalTeamTableViewCell, for: indexPath) as! GoalTeamTableViewCell
        cell.goal = goals[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        delegate?.didSelectGoal(goal: goals[indexPath.row])
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}
