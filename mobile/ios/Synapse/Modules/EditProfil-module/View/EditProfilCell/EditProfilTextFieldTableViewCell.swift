//
//  EditProfilTextFieldTableViewCell.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

class EditProfilTextFieldTableViewCell: UITableViewCell {

    @IBOutlet weak var errorLabel: UILabel!
    @IBOutlet weak var textField: UITextField!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.setTextField()
        errorLabel.isHidden = true
    }
    
  
}
