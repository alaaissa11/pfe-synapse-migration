//
//  DescriptionGoalTableViewCell.swift
//  Synapse
//
//  Created by macbook on 24/5/2022.
//

import UIKit

class DescriptionGoalTableViewCell: UITableViewCell {

    @IBOutlet weak var descriptionLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }
}
