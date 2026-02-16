//
//  Top2CollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 26/5/2022.
//

import UIKit

class Top2CollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var rangeImage: UIImageView!
    @IBOutlet weak var pointsLabel: UILabel!
    @IBOutlet weak var userLabel: UILabel!
    @IBOutlet weak var avatarImage: UIImageView!
    @IBOutlet weak var cardView: UIView!
    

    var topGenerous: TopGenerous?{
        didSet{
            userLabel.text = (topGenerous?.user?.prenom ?? "") + " " + (topGenerous?.user?.nom ?? "")
            pointsLabel.text = "\(topGenerous?.numberPoint ?? 0)" + " points"
            if  topGenerous?.user?.photoProfile != ""  {
                avatarImage.imageFromUrl(urlString: topGenerous?.user?.photoProfile ?? "")
            }else {
                avatarImage.image = UIImage(named: "defaultUser")
            }

        }
    }
    
    var topAppreciated: TopAppreciated?{
        didSet{
            userLabel.text = (topAppreciated?.user?.prenom ?? "") + " " + (topAppreciated?.user?.nom ?? "")
            pointsLabel.text = "\(topAppreciated?.numberPoint ?? 0)" + " points"
            if  topAppreciated?.user?.photoProfile != ""  {
                avatarImage.imageFromUrl(urlString: topAppreciated?.user?.photoProfile ?? "")
            }else {
                avatarImage.image = UIImage(named: "defaultUser")
            }

        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        cardView.roundCorners(.allCorners, radius: 8)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        avatarImage.roundCorners(.allCorners , radius: 6)
        avatarImage.layer.borderWidth = 1
        avatarImage.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        }

}
