//
//  GiftShopTableViewCell.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit

class GiftShopTableViewCell: UITableViewCell {
    
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var RedeemBtn: UIButton!
    @IBOutlet weak var pointsLabel: UILabel!
    @IBOutlet weak var libelleLabel: UILabel!
    @IBOutlet weak var unitésLabel: UILabel!
    @IBOutlet weak var jourLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var progressBar: UIProgressView!
    
    var delegate: GiftShopDelegate?
    
    private var task: URLSessionDataTask?
    override func prepareForReuse() {
        super.prepareForReuse()
        task?.cancel()
        task = nil
        iconImageView.image = nil
    }
    
    var gift: Gift?{
        didSet{
                    iconImageView.imageFromUrl(urlString: gift?.icon ?? "")
                    libelleLabel.text = gift?.libelle ?? ""
                    
                    let mutableAttributedString = NSMutableAttributedString()
                    let mutableAttributedString2 = NSMutableAttributedString()
                    
                    var nbrUnite = gift?.quantity ?? ""
                    let myAttribute0 = [ NSAttributedString.Key.foregroundColor: UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
                    
                    let myString1 = " "  + StringsLinker.GiftshopView.unites
                    let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor.black , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
                    
                    let myAttrString0 = NSAttributedString(string: nbrUnite, attributes: myAttribute0)
                    let myAttrString1 = NSAttributedString(string: myString1, attributes: myAttribute1)
                    mutableAttributedString.append(myAttrString0)
                    mutableAttributedString.append(myAttrString1)
                    
                    unitésLabel.attributedText  = mutableAttributedString
                    
                    let date = convertDate(dateDeadline: gift?.deadline ?? "")
                    
                    let nbrJr = calculDate(date: date)
                    let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
                    
                    let myString2 = " "  + StringsLinker.GiftshopView.days
                    let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor.black , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
                    
                    
                    let myAttrString2 = NSAttributedString(string: nbrJr, attributes: myAttribute2)
                    let myAttrString3 = NSAttributedString(string: myString2, attributes: myAttribute3)
                    mutableAttributedString2.append(myAttrString2)
                    mutableAttributedString2.append(myAttrString3)
                    
                    jourLabel.attributedText  = mutableAttributedString2
                    
                    pointsLabel.text =  "\(SessionManager.shared.connectedUserPoint?.collectedPointsSum ?? 0)" + "/" + "\(gift?.point ?? 0)"
                    
                    progressBar.progress = Float(SessionManager.shared.connectedUserPoint?.collectedPointsSum ?? 0)/Float(gift?.point ?? 0)
                    
                    if (progressBar.progress < 1) {
                        RedeemBtn.isEnabled = false
                        RedeemBtn.backgroundColor = UIColor.lightGray
                    }else {
                        RedeemBtn.isEnabled = true
                        RedeemBtn.backgroundColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1)

                        
                    }
           
        }
    }
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 7)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        progressBar.transform = CGAffineTransform(scaleX: 1, y: 5)
        RedeemBtn.roundCorners(.allCorners, radius: 4)
        RedeemBtn.setTitle(StringsLinker.GiftshopView.giftShopBtn, for: .normal)
    }
    
    
    
    func convertDate(dateDeadline: String?) -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ"
        return  dateFormatter.date(from: dateDeadline ?? "") ??  Date()
    }
    
    func calculDate(date : Date)-> String{
        
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.dateTimeStyle = .named
        let relativeDate = formatter.localizedString(for: date, relativeTo: Date())
        
        return relativeDate
    }
    
    @IBAction func buttonAction(_ sender: Any) {
        if let giftId = gift?.id{
            delegate?.didSelect(giftID: giftId)
        }
    }
}
