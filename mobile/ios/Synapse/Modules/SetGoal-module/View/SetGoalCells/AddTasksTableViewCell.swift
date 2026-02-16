//
//  AddTasksTableViewCell.swift
//  Synapse
//
//  Created by macbook on 2/6/2022.
//

import UIKit

class AddTasksTableViewCell: UITableViewCell {
   
    var delegate: SkillTasksTableViewCellDelegate?
    
    var task: Task?{
        didSet {
            taskDescription.text = task?.description ?? ""
            
        }
    }
    
    var isSelectedTask = false {
        didSet{
            if (isSelectedTask){
                addBtn.setSelectedTask()
                addBtn.setTitle("Added", for: .normal)
                
                cardView.backgroundColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0)
                taskDescription.textColor = UIColor.white
            }
            else {
                addBtn.setUnselectedTask()
                addBtn.setTitle("Add", for: .normal)
                cardView.backgroundColor = UIColor.white
                taskDescription.textColor = UIColor(red: 0.0 / 255.0, green: 0.0 / 255.0, blue: 0.0 / 255.0, alpha: 0.5)
            }
        }
    }
    
    @IBOutlet weak var taskDescription: UILabel!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var cardView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 3)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        addBtn.roundCorners(.allCorners, radius: 4)
        addBtn.setSelectedTask()
        cardView.backgroundColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0)
        taskDescription.textColor = UIColor.white
    }
    
    @IBAction func buttonAddedTapped(sender: AnyObject) {
        delegate?.didSelect(task: task)
    }
}
