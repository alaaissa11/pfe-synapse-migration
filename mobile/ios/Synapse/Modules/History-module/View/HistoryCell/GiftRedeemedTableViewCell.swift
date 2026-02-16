//
//  GiftRedeemedTableViewCell.swift
//  Synapse
//
//  Created by macbook on 7/6/2022.
//

import UIKit

class GiftRedeemedTableViewCell: UITableViewCell {
    
    var historyGifts: HistoryGifts?{
        didSet{
            dateLabel.text = convertDate(date: historyGifts?.dateValidation)
            descriptionLabel.text = StringsLinker.HistoryView.historyGiftMessage + " " + (historyGifts?.gift ?? "")
            pointsLabel.text =  String(historyGifts?.nbrePoints ?? 0) + " points"
        }
    }
    
    
    @IBOutlet weak var giftTitle: UILabel!
    @IBOutlet weak var pointsLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        giftTitle.text = StringsLinker.HistoryView.historyGiftTitle
    }
    
    func convertDate(date: String?) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        let date1 = dateFormatter.date(from: date ?? "") ??  Date()
        if #available(iOS 15.0, *) {
            let relativeDate = date1.formatted(date: .abbreviated, time: .omitted)
            return relativeDate
        } else {
            return Date().toString(dateFormat: "yyyy-MM-dd")
        }
        
    }
    
    
}
