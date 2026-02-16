//
//  FiltrageButonsTableViewCell.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit


class SecondFiltrageTableViewCell: UITableViewCell {
    
    @IBOutlet weak var doneBtn: UIButton!
    @IBOutlet weak var inProgressBtn: UIButton!
    @IBOutlet weak var allBtn: UIButton!
    
    var delegate: ManagerGoalsDelegate?
    var isforTeam = false
    
    var selectedFilter: GoalFilterType = .inProgress{
        didSet{
            setUpButtons(with: selectedFilter)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupUI()
        allBtn.setSelected()
    }
    
    func setupUI(){
        allBtn.roundCorners(.allCorners, radius: 4)
        doneBtn.roundCorners(.allCorners, radius: 4)
        inProgressBtn.roundCorners(.allCorners, radius: 4)
    }
    
    func setUpButtons(with filter: GoalFilterType){
        switch filter{
        case .all:
            allBtn.setSelected()
            doneBtn.setUnselected()
            inProgressBtn.setUnselected()
        case .inProgress:
            allBtn.setUnselected()
            doneBtn.setUnselected()
            inProgressBtn.setSelected()
        case .done:
            allBtn.setUnselected()
            doneBtn.setSelected()
            inProgressBtn.setUnselected()
        }
    }
}
