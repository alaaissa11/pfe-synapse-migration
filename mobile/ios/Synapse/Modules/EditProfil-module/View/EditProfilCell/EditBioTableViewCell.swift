//
//  EditBioTableViewCell.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

class EditBioTableViewCell: UITableViewCell {

    @IBOutlet weak var textField: UITextField!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.setTextField()
        textField.setRightPaddingPoints(20)
        textField.layer.sublayerTransform = CATransform3DMakeTranslation(0, 10, 0)
       
    }


    
}
