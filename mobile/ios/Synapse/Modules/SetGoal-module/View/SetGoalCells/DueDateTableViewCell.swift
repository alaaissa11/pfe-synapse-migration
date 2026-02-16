//
//  DueDateTableViewCell.swift
//  Synapse
//
//  Created by macbook on 31/5/2022.
//

import UIKit

class DueDateTableViewCell: UITableViewCell {

    @IBOutlet weak var titleSectionLabel: UILabel!
    @IBOutlet weak var errorDate: UILabel!
    @IBOutlet weak var cornerView: UIView!
    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var textField: UITextField!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        titleSectionLabel.text = StringsLinker.SetGoal.setGoalDate
        textField.setTextField()
        textField.placeholder = StringsLinker.SetGoal.setGoalAddDate
        errorDate.isHidden = true
        cornerView.roundCorners([ .topRight , .bottomRight], radius: 6)
    }
}

extension DueDateTableViewCell: DatePickerDelgate{
    func datePicked(title: String) {
        textField.text = title
    }
}
