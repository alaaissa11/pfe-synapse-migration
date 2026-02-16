//
//  LeadboardSectionTableViewCell.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

class LeadboardSectionTableViewCell: UITableViewCell {

    @IBOutlet weak var seeAllBtn: UIButton!
    @IBOutlet weak var label: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        seeAllBtn.roundCorners(.allCorners, radius: 4)
    }

 
    
}
