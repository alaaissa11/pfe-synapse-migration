//
//  TaskTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

class TaskTableViewCell: UITableViewCell {
    
    var delegate: DetailsGoalDelegate?
    
    var task: Task?{
        didSet{
            descriptionLabel.text = task?.description
        }
    }
    var isSelectedTask = false {
        didSet{
            if (isSelectedTask){
                doneBtn.setSelectedTask()
                doneBtn.setTitle(StringsLinker.DetailsGoals.detailsGoalsDoneBtn, for: .normal)
                cardView.backgroundColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0)
                descriptionLabel.textColor = UIColor.white
            }
            else if task?.done == true {
                doneBtn.setSelectedTask()
                doneBtn.setTitle(StringsLinker.DetailsGoals.detailsGoalsDoneBtn, for: .normal)
                doneBtn.isEnabled = false
                cardView.backgroundColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0)
                descriptionLabel.textColor = UIColor.white
            }else{
                doneBtn.setUnselectedTask()
                doneBtn.setTitle(StringsLinker.DetailsGoals.detailsGoalsCompleteBtn, for: .normal)
                cardView.backgroundColor = UIColor.white
                descriptionLabel.textColor = UIColor(red: 0.0 / 255.0, green: 0.0 / 255.0, blue: 0.0 / 255.0, alpha: 0.5)
            }
        }
    }
    
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var doneBtn: UIButton!
    @IBOutlet weak var cardView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 3)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        doneBtn.roundCorners(.allCorners, radius: 4)
    }
    
    @IBAction func doneAction(_ sender: Any) {
        delegate?.didSelect(task: task)
    }
}
