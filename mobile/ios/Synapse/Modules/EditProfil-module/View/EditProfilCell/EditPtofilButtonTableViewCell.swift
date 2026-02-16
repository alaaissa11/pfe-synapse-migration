//
//  EditPtofilButtonTableViewCell.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

class EditPtofilButtonTableViewCell: UITableViewCell {
    
    @IBOutlet weak var btn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        btn.roundCorners(.allCorners, radius: 8)
    }

  
    
}
