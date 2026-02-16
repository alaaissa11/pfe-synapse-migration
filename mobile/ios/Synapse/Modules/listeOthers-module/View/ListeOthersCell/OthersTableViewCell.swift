//
//  OthersTableViewCell.swift
//  Synapse
//
//  Created by macbook on 19/7/2022.
//

import UIKit

class OthersTableViewCell: UITableViewCell {
    
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var functionLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var avatarImageView: UIImageView!
    
    private var task: URLSessionDataTask?
    override func prepareForReuse() {
        super.prepareForReuse()
        task?.cancel()
        task = nil
        avatarImageView.image = nil
    }
    
    var recepiant: Recepiant? {
        didSet{
            if (recepiant?.urlPhotoProfile != nil) && (recepiant?.urlPhotoProfile != ""){
                avatarImageView.imageFromUrl(urlString: recepiant?.urlPhotoProfile ?? "")
            }else {
                avatarImageView.image = Images.defaultUser
            }
            nameLabel.text = (recepiant?.prenom ?? "") + " " + (recepiant?.nom ?? "")
            functionLabel.text = recepiant?.function ?? ""
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        avatarImageView.roundCorners(.allCorners, radius: 5)
        avatarImageView.layer.borderWidth = 2
        avatarImageView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
    }
}
