//
//  CommentDetailsGoalTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

class CommentDetailsGoalTableViewCell: UITableViewCell {

    @IBOutlet weak var textField: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.roundCorners(.allCorners, radius: 8)
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1.0).cgColor
        textField.setLeftPaddingPoints(20)
        textField.setRightPaddingPoints(20)
    }
}
