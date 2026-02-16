//
//  LikeRecognitionTableViewCell.swift
//  Synapse
//
//  Created by macbook on 25/7/2022.
//

import UIKit

class LikeRecognitionTableViewCell: UITableViewCell {
    
    var users: Recepiant? {
        didSet{
            if let image = users?.urlPhotoProfile{
                avatarImageView.imageFromUrl(urlString: image)
            }else {
                avatarImageView.image = Images.defaultUser
            }
            nameLabel.text = (users?.prenom ?? "") + " " + (users?.nom ?? "")
        }
    }
    
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var heartImageView: UIImageView!
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        avatarImageView.layer.borderWidth = 1
        avatarImageView.roundCorners(.allCorners , radius: 1)
        avatarImageView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        cardView.roundCorners(.allCorners, radius: 6)
    }
}
