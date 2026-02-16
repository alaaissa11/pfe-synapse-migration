//
//  PhotoTableViewCell.swift
//  Synapse
//
//  Created by macbook on 9/8/2022.
//

import UIKit

class PhotoTableViewCell: UITableViewCell {
    
    var photos: String? {
        didSet{
            photo.imageFromUrl(urlString: photos ?? "")
        }
    }
    
    @IBOutlet weak var photo: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        photo.dropImageShadow()
        photo.roundCorners(.allCorners, radius: 6)
        photo.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        photo.layer.borderWidth = 2
    }
}
