//
//  ButtonAddTableViewCell.swift
//  Synapse
//
//  Created by macbook on 13/5/2022.
//

import UIKit

class ButtonAddTableViewCell: UITableViewCell {

    @IBOutlet weak var button: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        button.roundCorners(.allCorners, radius: 4)
        button.titleLabel?.font = .applyFont(font: .geomaRegularDemo, size: 12)
    }

  
    
    
}
