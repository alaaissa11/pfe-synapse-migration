//
//  AdedNoteTableViewCell.swift
//  Synapse
//
//  Created by macbook on 2/6/2022.
//

import UIKit

class AdedNoteTableViewCell: UITableViewCell {

    @IBOutlet weak var textField: UITextView!
    @IBOutlet weak var titleSectionLabel: UILabel!
    var delegate: SetGoalDelegate?

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        titleSectionLabel.text = StringsLinker.SetGoal.setGoalNote
        textField.roundCorners(.allCorners, radius: 8)
        textField.layer.sublayerTransform = CATransform3DMakeTranslation(0, 10, 0)
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
    }

    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text{
            delegate?.commentDidChange(text: text)
        }
    }
    
}
