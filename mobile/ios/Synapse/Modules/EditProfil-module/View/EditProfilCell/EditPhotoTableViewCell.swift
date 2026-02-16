//
//  EditPhotoTableViewCell.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

class EditPhotoTableViewCell: UITableViewCell {

    @IBOutlet weak var editPictureBtn: UIButton!
    @IBOutlet weak var avatarImage: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        avatarImage.roundCorners(.allCorners, radius: 8)
        avatarImage.layer.borderWidth = 3
        avatarImage.layer.borderColor = UIColor(red:255/255, green:225/255, blue:106/255, alpha: 1).cgColor
       
    }

    
}
