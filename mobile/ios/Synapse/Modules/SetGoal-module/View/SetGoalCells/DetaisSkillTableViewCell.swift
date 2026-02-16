//
//  DetaisSkillTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/6/2022.
//

import UIKit

class DetaisSkillTableViewCell: UITableViewCell {

    @IBOutlet weak var descriptionLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }


    
}
