//
//  TitleDetailsGoalTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

class TitleDetailsGoalTableViewCell: UITableViewCell {

    @IBOutlet weak var label: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }
}
