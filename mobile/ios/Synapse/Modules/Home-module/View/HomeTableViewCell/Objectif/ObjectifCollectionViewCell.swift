//
//  ObjectifCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 12/5/2022.
//

import UIKit

class ObjectifCollectionViewCell: UICollectionViewCell {


    @IBOutlet weak var taskLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var managerLabel: UILabel!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var cornerView: UIView!
    
    var goal: Goal?{
        didSet{
            managerLabel.text = StringsLinker.GoalsView.goalsBy  + (goal?.userSender?.prenom ?? "") + " " + (goal?.userSender?.nom ?? "")
            dateLabel.text = goal?.deadLine
            titleLabel.text = goal?.nom
            descriptionLabel.text = goal?.description ?? ""
            let doneTasks = goal?.tasks?.filter { $0.done == true }
            taskLabel.text = "\(doneTasks?.count ?? 0)/\(goal?.tasks?.count ?? 0)"
            if goal?.tasks?.count != 0{
                progressView.progress = Float((doneTasks?.count ?? 0))/Float((goal?.tasks?.count ?? 0))
                
            }
         
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        cornerView.roundCorners(.allCorners, radius: 10)
        cornerView.dropShadow(color: UIColor.shadowGrayColor)
        progressView.transform = CGAffineTransform(scaleX: 1, y: 4)
    }

}
