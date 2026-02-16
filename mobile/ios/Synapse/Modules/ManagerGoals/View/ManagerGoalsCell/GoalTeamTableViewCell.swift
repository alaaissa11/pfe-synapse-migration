//
//  GoalTeamTableViewCell.swift
//  Synapse
//
//  Created by macbook on 26/5/2022.
//

import UIKit

class GoalTeamTableViewCell: UITableViewCell {

    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var progressLabel: UILabel!
    @IBOutlet weak var goalDescLabel: UILabel!
    @IBOutlet weak var goalNameLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    
    var goal: Goal?{
        didSet{
            dateLabel.text = goal?.deadLine
            goalNameLabel.text = goal?.nom
            goalDescLabel.text = goal?.description
            let doneTasks = goal?.tasks?.filter { $0.done == true }
            progressLabel.text = "\(doneTasks?.count ?? 0)/\(goal?.tasks?.count ?? 0)"
            if goal?.tasks?.count != 0{
                progressBar.progress = Float((doneTasks?.count ?? 0))/Float((goal?.tasks?.count ?? 0))
                
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 7)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        let scaleY = progressBar.frame.height > progressLabel.frame.height/4 ? 3.1 : 6
        progressBar.transform = CGAffineTransform(scaleX: 1, y: scaleY)
    }


    
}
