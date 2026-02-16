//
//  CommentTableViewCell.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import UIKit


class CommentTableViewCell: UITableViewCell {

    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var commentTextView: UITextView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var avatarImageView: UIImageView!
    
    var comment: Comments?{
        didSet{
            if let image = comment?.pictureUrl{
                avatarImageView.imageFromUrl(urlString: image)
            }else {
                avatarImageView.image = UIImage(named: "defaultUser")
            }
            commentTextView.text = comment?.comment ?? ""
            userNameLabel.text = (comment?.prenom ?? "") + " " + (comment?.nom ?? "")
            let date = convertDate(dateCreation: comment?.date ?? "")
            dateLabel.text = calculDate(date: date)
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        commentTextView.sizeToFit()
        avatarImageView.layer.borderWidth = 1
        avatarImageView.roundCorners(.allCorners , radius: 1)
        avatarImageView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        cardView.roundCorners(.allCorners, radius: 6)
    }

    func convertDate(dateCreation: String?) -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZZZZZ"
        return  dateFormatter.date(from: dateCreation ?? "") ??  Date()
    }
    
    func calculDate(date : Date)-> String{
        
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.dateTimeStyle = .named
        let relativeDate = formatter.localizedString(for: date, relativeTo: Date())
        
        return relativeDate
    }
    
}
