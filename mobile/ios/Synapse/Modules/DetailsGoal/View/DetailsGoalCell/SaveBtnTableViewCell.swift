//
//  SaveBtnTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

class SaveBtnTableViewCell: UITableViewCell {

    @IBOutlet weak var saveBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        saveBtn.roundCorners(.allCorners, radius: 8)
    }
}
