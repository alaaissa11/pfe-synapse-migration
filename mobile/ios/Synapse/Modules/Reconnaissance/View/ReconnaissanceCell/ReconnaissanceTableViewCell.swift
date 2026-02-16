//
//  ReconnaissanceTableViewCell.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//

import UIKit

class ReconnaissanceTableViewCell: UITableViewCell {
    
    @IBOutlet weak var recepiantUsers: UIButton!
    @IBOutlet weak var listePhotoBtn: UIButton!
    @IBOutlet weak var listeLikeBtn: UIButton!
    @IBOutlet weak var likeImageView: UIImageView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var fileLabel: UILabel!
    @IBOutlet weak var commentLabel: UILabel!
    @IBOutlet weak var commentBtn: UIButton!
    @IBOutlet weak var likeLabel: UILabel!
    @IBOutlet weak var likeBtn: UIButton!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var senderImageView: UIImageView!
    @IBOutlet weak var userImageView: UIImageView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var recepiantUsersLabel: UILabel!
    
    var delegate: ReconnaissancesDelegate?
    var recepiant: String = ""
    var userRecepiant: String = ""
    var nbrRecepiant: Int = 0
    
    private var task: URLSessionDataTask?
    override func prepareForReuse() {
        super.prepareForReuse()
        task?.cancel()
        task = nil
        userImageView.image = nil
        senderImageView.image = nil
        
    }
    
    var reconnaissance: Reconnaissance?{
        didSet{
            
            let mutableAttributedString = NSMutableAttributedString()
            let mutableAttributedString2 = NSMutableAttributedString()
            
            
            if (reconnaissance?.recepiants?.count ?? 0 == 1){
                userRecepiant = (reconnaissance?.recepiants?.first?.prenom ?? "") + " " + (reconnaissance?.recepiants?.first?.nom ?? "")
                recepiantUsersLabel.text = userRecepiant
                recepiantUsers.isEnabled = false
                // image recepiant
                if (reconnaissance?.recepiants?.first?.urlPhotoProfile != nil )&&(reconnaissance?.recepiants?.first?.urlPhotoProfile != "") {
                    userImageView.imageFromUrl(urlString: reconnaissance?.recepiants?.first?.urlPhotoProfile ?? "")
                }else {
                    userImageView.image = UIImage(named: "defaultUser")
                }
                
            } else{
                //default groupe image
                userImageView.image = UIImage(named: "GroupUser")
                //button
                recepiantUsers.isEnabled = true
                userRecepiant = (reconnaissance?.recepiants?.first?.prenom ?? "") + " " + (reconnaissance?.recepiants?.first?.nom ?? "")
                let myAttributeRecepiant = [ NSAttributedString.Key.foregroundColor: UIColor.black , NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 14.0)!]
                nbrRecepiant = (reconnaissance?.recepiants?.count ?? 0) - 1
                if   nbrRecepiant == 1  {
                    recepiant = "  " + StringsLinker.RecognitionView.recognitionAnd + " " + String(nbrRecepiant) + "  " + StringsLinker.RecognitionView.recognitionOther
                }else{
                    recepiant = "  " + StringsLinker.RecognitionView.recognitionAnd + " " + String(nbrRecepiant) + "  " + StringsLinker.RecognitionView.recognitionOthers
                }
                let myAttributeRecepiantCount = [ NSAttributedString.Key.foregroundColor: UIColor(red:53/255, green:56/255, blue:63/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
                let myAttrString6 = NSAttributedString(string: userRecepiant, attributes: myAttributeRecepiant)
                let myAttrString7 = NSAttributedString(string: recepiant, attributes: myAttributeRecepiantCount)
                mutableAttributedString2.append(myAttrString6)
                mutableAttributedString2.append(myAttrString7)
                recepiantUsersLabel.attributedText = mutableAttributedString2
            }
            
            
            // description
            let myString0 = StringsLinker.RecognitionView.recognitionReceived + " "
            let myAttribute0 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
            let myString1 = "\(reconnaissance?.pointNumber ?? 0)"
            let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
            let myString2 = " " + StringsLinker.RecognitionView.recognitionPointsFor + " "
            let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1)   , NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 12.0)!]
            let myString3 = reconnaissance?.recognitionType?.libelle ?? ""
            let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
            let myString4 = " " + StringsLinker.RecognitionView.recognitionFrom + " "
            let myAttribute4 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
            let myString5 = (reconnaissance?.sender?.prenom ?? "") + " "  + (reconnaissance?.sender?.nom ?? "")
            let myAttribute5 = [ NSAttributedString.Key.foregroundColor: UIColor.black  , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
            let myAttrString0 = NSAttributedString(string: myString0, attributes: myAttribute0)
            let myAttrString1 = NSAttributedString(string: myString1, attributes: myAttribute1)
            let myAttrString2 = NSAttributedString(string: myString2, attributes: myAttribute2)
            let myAttrString3 = NSAttributedString(string: myString3, attributes: myAttribute3)
            let myAttrString4 = NSAttributedString(string: myString4, attributes: myAttribute4)
            let myAttrString5 = NSAttributedString(string: myString5, attributes: myAttribute5)
            mutableAttributedString.append(myAttrString0)
            mutableAttributedString.append(myAttrString1)
            mutableAttributedString.append(myAttrString2)
            mutableAttributedString.append(myAttrString3)
            mutableAttributedString.append(myAttrString4)
            mutableAttributedString.append(myAttrString5)
            descriptionLabel.attributedText  = mutableAttributedString
            
            
            //date
            dateLabel.text = convertDate(dateReconnaissance: reconnaissance?.dateCreation ?? "")
            //images sender
            if let image1 = reconnaissance?.sender?.urlPhotoProfile {
                senderImageView.imageFromUrl(urlString: image1)
            }else {
                senderImageView.image = UIImage(named: "defaultUser")
            }
            //add like
            if ((reconnaissance?.userLikes?.firstIndex(where: {$0 == SessionManager.shared.connectedUser?.userID})) != nil){
                likeBtn.isEnabled = false
                likeImageView.image = UIImage(named: "heart")
            }else {
                likeBtn.isEnabled = true
                likeImageView.image = UIImage(named: "Icon feather-heart")
            }
            // likes
            if (reconnaissance?.userLikes?.count ?? 0) > 1 {
                likeLabel.text = "\(reconnaissance?.userLikes?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionLikes
            }else {
                likeLabel.text = "\(reconnaissance?.userLikes?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionLike
            }
            //files
            if (reconnaissance?.urlFiles?.count ?? 0) > 1 {
                fileLabel.text = "\(reconnaissance?.urlFiles?.count ?? 0)" + " Photos"
            }else {
                fileLabel.text = "\(reconnaissance?.urlFiles?.count ?? 0)" + " Photo"
            }
            //Comments
            if (reconnaissance?.comments?.count ?? 0) > 1 {
                commentLabel.text = "\(reconnaissance?.comments?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionComments
            }else {
                commentLabel.text = "\(reconnaissance?.comments?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionComment
            }
            
        }
    }
    
    @IBAction func commentAction(_ sender: Any) {
        delegate?.didSelect(reconnnaisanceId: reconnaissance?.id ?? "")
    }
    
    @IBAction func photoAction(_ sender: Any) {
        delegate?.didSelect(reconnnaisanceId: reconnaissance?.id ?? "")
    }
    @IBAction func othersAction(_ sender: Any) {
        delegate?.didSelect(reconnnaisanceId: reconnaissance?.id ?? "")
        
    }
    
    @IBAction func showListeLikeAction(_ sender: Any) {
        delegate?.didSelect(reconnnaisanceId: reconnaissance?.id ?? "")
    }
    
    @IBAction func likeAction(_ sender: Any) {
        likeBtn.isEnabled = false
        likeImageView.image = UIImage(named: "heart")
        if (reconnaissance?.userLikes?.count ?? 0) > 1 {
            likeLabel.text = String((reconnaissance?.userLikes?.count ?? 0) + 1 ) + " " + StringsLinker.RecognitionView.recognitionLikes
        }else {
            likeLabel.text = String((reconnaissance?.userLikes?.count ?? 0) + 1) + " " + StringsLinker.RecognitionView.recognitionLike
        }
        delegate?.didSelect(reconnnaisanceId: reconnaissance?.id ?? "")
        
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        containerView.roundCorners(.allCorners, radius: 10)
        containerView.dropShadow(color: UIColor.shadowGrayColor)
        userImageView.roundCorners(.allCorners, radius: 5)
        senderImageView.roundCorners(.allCorners, radius: 5)
        userImageView.layer.borderWidth = 2
        senderImageView.layer.borderWidth = 2
        userImageView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        senderImageView.layer.borderColor = UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1).cgColor
    }
    
    
    
    func convertDate(dateReconnaissance: String?) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyyy-MM-dd HH:mm:ss.SSSSSSZ"
        let dateReconnaissance2 = (dateReconnaissance ?? "") + "00"
        let date =  dateFormatter.date(from: dateReconnaissance2 ) ?? Date()
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.dateTimeStyle = .named
        let relativeDate = formatter.localizedString(for: date, relativeTo: Date())
        return relativeDate
    }
    
    
    
}
