//
//  GoalsTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

class GoalsTableViewCell: UITableViewCell {

    @IBOutlet weak var managerNameLabel: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var progressLabel: UILabel!
    @IBOutlet weak var goalStatusLabel: UILabel!
    @IBOutlet weak var goalNameLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    
    
    var goal: Goal?{
        didSet{
            managerNameLabel.text = StringsLinker.GoalsView.goalsBy +  (goal?.userSender?.prenom ?? "") + " " + (goal?.userSender?.nom ?? "")
            dateLabel.text = goal?.deadLine
            goalNameLabel.text = goal?.nom
            goalStatusLabel.text = goal?.description ?? ""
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
