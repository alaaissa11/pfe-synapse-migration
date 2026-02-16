//
//  titleSetGoalTableViewCell.swift
//  Synapse
//
//  Created by macbook on 22/6/2022.
//

import UIKit

class titleSetGoalTableViewCell: UITableViewCell {
    
    var delegate: SetGoalDelegate?

    @IBOutlet weak var errorName: UILabel!
    @IBOutlet weak var titleSectionLabel: UILabel!
    @IBOutlet weak var textField: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.setTextField()
        errorName.isHidden = true
        titleSectionLabel.text = StringsLinker.SetGoal.setGoalNameGoal
        textField.placeholder = StringsLinker.SetGoal.setGoalNameGoal
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text{
            delegate?.titleDidChange(text: text)
        }
    }

    
}
