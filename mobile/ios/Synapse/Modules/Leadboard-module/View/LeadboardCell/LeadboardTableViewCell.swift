//
//  LeadboardTableViewCell.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

class LeadboardTableViewCell: UITableViewCell {

    @IBOutlet weak var pointsLabel: UILabel!
    @IBOutlet weak var userLabel: UILabel!
    @IBOutlet weak var firstImageView: UIImageView!
    @IBOutlet weak var range: UILabel!
    @IBOutlet weak var roundView: UIView!
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    
    
    private var task: URLSessionDataTask?
     override func prepareForReuse() {
         super.prepareForReuse()
         task?.cancel()
         task = nil
         avatarImageView.image = nil
         userLabel.text = nil
         pointsLabel.text = nil 
     }
    
    var topGenerous: TopGenerous?{
        didSet{
            userLabel.text = (topGenerous?.user?.prenom ?? "") + " " + (topGenerous?.user?.nom ?? "")
            pointsLabel.text = "\(topGenerous?.numberPoint ?? 0)" + " points"
            if  topGenerous?.user?.photoProfile != ""  {
            avatarImageView.imageFromUrl(urlString: topGenerous?.user?.photoProfile ?? "")
            }else {
                avatarImageView.image = UIImage(named: "defaultUser")
            }
        }
    }
    var topAppreciated: TopAppreciated?{
        didSet{
            userLabel.text = (topAppreciated?.user?.prenom ?? "") + " " + (topAppreciated?.user?.nom ?? "")
            pointsLabel.text = "\(topAppreciated?.numberPoint ?? 0)" + " points"
            if topAppreciated?.user?.photoProfile != "" {
            avatarImageView.imageFromUrl(urlString: topAppreciated?.user?.photoProfile ?? "")
            }else {
                avatarImageView.image = UIImage(named: "defaultUser")
            }

        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        avatarImageView.roundCorners(.allCorners , radius: 6)
        roundView.roundCorners(.allCorners , radius: 20)
        avatarImageView.layer.borderWidth = 2
        avatarImageView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
    
    }
}
