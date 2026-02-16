//
//  NotificationCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 12/5/2022.
//

import UIKit

class NotificationCollectionViewCell: UICollectionViewCell {
    
    var notification: Notification?{
        didSet{
            descriptionLabel.text = notification?.description
            dateLabel.text = convertDate(dateNotification: notification?.date ?? "")
            
            if (notification?.type == "R")
            {   typeLabel.text = StringsLinker.NotificationView.notificationRecognition
                iconImageView.image = UIImage(named: "reconnaissance-1")
            } else if (notification?.type == "G") || (notification?.type == "CO") || (notification?.type == "T")  {
                typeLabel.text = StringsLinker.NotificationView.notificationChallenges
                iconImageView.image = UIImage(named: "challenge")
            } else if(notification?.type == "L"){
                typeLabel.text = StringsLinker.NotificationView.notificationLike
                iconImageView.image = UIImage(named: "heart")
            } else if(notification?.type == "C") || (notification?.type == "CG"){
                typeLabel.text = StringsLinker.NotificationView.notificationComment
                iconImageView.image = UIImage(named: "chat-bubble")
            }else if(notification?.type == "GA") || (notification?.type == "Gi") || (notification?.type == "GR"){
                typeLabel.text = StringsLinker.NotificationView.notificationGift
                iconImageView.image = UIImage(named: "GreenGift")
            }
            
        }
    }
    
    var comment: GoalComment?{
        didSet{
            descriptionLabel.text = comment?.description
            dateLabel.text = convertDate(dateNotification: comment?.date)
            typeLabel.text = comment?.userName
            iconImageView.imageFromUrl(urlString: comment?.pic ?? "")

        }
    }

    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var cornerView: UIView!
    @IBOutlet weak var descriptionLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        cornerView.roundCorners(.allCorners, radius: 10)
        cornerView.dropShadow(color: UIColor.shadowGrayColor)
    }

    func convertDate(dateNotification: String?) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZZZZZ"
        let date =  dateFormatter.date(from: dateNotification ?? "" )
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.dateTimeStyle = .named
        let relativeDate = formatter.localizedString(for: date ?? Date(), relativeTo: Date())
        return relativeDate
            }
}
