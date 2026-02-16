//
//  ChallengeNotifTableViewCell.swift
//  Synapse
//
//  Created by macbook on 20/5/2022.
//

import UIKit

class ChallengeNotifTableViewCell: UITableViewCell {
    
    var notification: Notification?{
        didSet{
            label.text = notification?.description
            dateLabel.text = notification?.date?.convertDate(withFormat: "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZZZZZ")
            
            switch notification?.type {
            case "R":
                typeLabel.text = StringsLinker.NotificationView.notificationRecognition
                iconImageView.image = UIImage(named: "reconnaissance-1")
            case "G","CO","T":
                typeLabel.text = StringsLinker.NotificationView.notificationChallenges
                iconImageView.image = UIImage(named: "challenge")
            case "L":
                typeLabel.text = StringsLinker.NotificationView.notificationLike
                iconImageView.image = UIImage(named: "heart")
            case "C","CG":
                typeLabel.text = StringsLinker.NotificationView.notificationComment
                iconImageView.image = UIImage(named: "chat-bubble")
            case "GA","Gi","GR":
                typeLabel.text = StringsLinker.NotificationView.notificationGift
                iconImageView.image = UIImage(named: "GreenGift")
            default:
                print("type not found")
            }
        }
    }
    
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var cardView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
    }
}
