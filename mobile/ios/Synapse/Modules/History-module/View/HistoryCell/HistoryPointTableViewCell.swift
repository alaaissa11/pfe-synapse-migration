//
//  HistoryPointTableViewCell.swift
//  Synapse
//
//  Created by macbook on 7/6/2022.
//

import UIKit

class HistoryPointTableViewCell: UITableViewCell {
    
    var historyPoints: HistoryPoints?{
        didSet{
            let date = convertDate(date: historyPoints?.createdDate)
            dateLabel.text = calculDate(date: date)
            if (historyPoints?.isReceveid == false){
                titleLabel.textColor = UIColor(red: 19.0 / 255.0, green: 93.0 / 255.0, blue: 223.0 / 255.0, alpha: 1)
                titleLabel.text = StringsLinker.HistoryView.historySentPointsTitle
                let name = (historyPoints?.collaborateur?.prenom ?? "") + " " + (historyPoints?.collaborateur?.nom ?? "")
                iconImageView.image = UIImage(named: "bluePoint")
                descriptionLabel.text = StringsLinker.HistoryView.historyMessageSent + " " + name
                pointLabel.text =  "\(historyPoints?.pointsNumber ?? "")" + " points"
                pointLabel.textColor = UIColor(red: 19.0 / 255.0, green: 93.0 / 255.0, blue: 223.0 / 255.0, alpha: 1)
                
            }else {
                titleLabel.textColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
                titleLabel.text = StringsLinker.HistoryView.historyReceivedPointsTitle
                iconImageView.image = UIImage(named: "GreenPoint")
                var nameUser = (historyPoints?.collaborateur?.prenom ?? "") + " " + (historyPoints?.collaborateur?.nom ?? "")

                descriptionLabel.text = StringsLinker.HistoryView.historyMessageReceived + " " + nameUser
                pointLabel.textColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
                pointLabel.text = "\(historyPoints?.pointsNumber ?? "")" + " points"
                
            }
        }
    }
    
    @IBOutlet weak var pointLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        
    }
    
    func convertDate(date: String?) -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
        return  dateFormatter.date(from: date ?? "") ??  Date()
    }
    
    func calculDate(date : Date)-> String{
        if #available(iOS 15.0, *) {
            let relativeDate = date.formatted(date: .abbreviated, time: .omitted)
            return relativeDate
        } else {
            return Date().toString(dateFormat: "yyyy-MM-dd")
        }
        
    }
    
}
