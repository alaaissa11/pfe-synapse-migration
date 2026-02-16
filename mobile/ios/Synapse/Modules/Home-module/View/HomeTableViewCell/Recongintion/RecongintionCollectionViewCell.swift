//
//  RecongintionCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 13/5/2022.
//

import UIKit

class RecongintionCollectionViewCell: UICollectionViewCell {

    var recepiant: String = ""

    @IBOutlet weak var likeImageView: UIImageView!
    @IBOutlet weak var fileLabel: UILabel!
    @IBOutlet weak var commentLabel: UILabel!
    @IBOutlet weak var likeLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var UserLabel: UILabel!
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var image2: UIImageView!
    @IBOutlet weak var image1: UIImageView!
    @IBOutlet weak var cornerView: UIView!
    
    
    private var task: URLSessionDataTask?
     override func prepareForReuse() {
         super.prepareForReuse()
         task?.cancel()
         task = nil

     }
    
    var reconnaissance: Reconnaissance?{
        didSet{
            if ((reconnaissance?.userLikes?.firstIndex(where: {$0 == SessionManager.shared.connectedUser?.userID})) != nil)
                 {
                likeImageView.image = UIImage(named: "heart")
            }
            else {
                likeImageView.image = UIImage(named: "Icon feather-heart")
            }
            let mutableAttributedString = NSMutableAttributedString()
            let mutableAttributedString2 = NSMutableAttributedString()
            
            let userRecepiant = (reconnaissance?.recepiants?[0].prenom ?? "") + " " + (reconnaissance?.recepiants?[0].nom ?? "")
          
            if (reconnaissance?.recepiants?.count ?? 0 > 1){
 
            image1.image = UIImage(named: "GroupUser")
                
            let myAttributeRecepiant = [ NSAttributedString.Key.foregroundColor: UIColor.black , NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 14.0)!]
            let nbrRecepiant = (reconnaissance?.recepiants?.count ?? 0) - 1
                
                if nbrRecepiant > 1 {
             recepiant =  " " + StringsLinker.RecognitionView.recognitionAnd + String(nbrRecepiant) + " " + StringsLinker.RecognitionView.recognitionOthers
                }else{
             recepiant = " " + StringsLinker.RecognitionView.recognitionAnd + String(nbrRecepiant) + " " + StringsLinker.RecognitionView.recognitionOther

                }
            let myAttributeRecepiantCount = [ NSAttributedString.Key.foregroundColor: UIColor(red:53/255, green:56/255, blue:63/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
                
                let myAttrString6 = NSAttributedString(string: userRecepiant, attributes: myAttributeRecepiant)
                let myAttrString7 = NSAttributedString(string: recepiant, attributes: myAttributeRecepiantCount)

           
                mutableAttributedString2.append(myAttrString6)
                mutableAttributedString2.append(myAttrString7)

                UserLabel.attributedText = mutableAttributedString2
            } else {
                UserLabel.text = userRecepiant
                if (reconnaissance?.recepiants?.first?.urlPhotoProfile != nil )&&(reconnaissance?.recepiants?.first?.urlPhotoProfile != "") {
                    image1.imageFromUrl(urlString: reconnaissance?.recepiants?.first?.urlPhotoProfile ?? "")
                }else {
                    image1.image = UIImage(named: "defaultUser")
                }

            }

            let myString0 = " " + StringsLinker.RecognitionView.recognitionReceived + " "
            let myAttribute0 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1), NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
                 
            let myString1 = "\(reconnaissance?.pointNumber ?? 0)"
            let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
                 
            let myString2 = " " + StringsLinker.RecognitionView.recognitionPointsFor + " "
                 let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1)   , NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 12.0)!]
                
            let myString3 = reconnaissance?.recognitionType?.libelle ?? ""
                 let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
                 
            let myString4 = " " + StringsLinker.RecognitionView.recognitionFrom + " "
                 let myAttribute4 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
                 
            let myString5 = (reconnaissance?.sender?.prenom ?? "") + " " + (reconnaissance?.sender?.nom ?? "")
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

                 label.attributedText  = mutableAttributedString
            //files
            if (reconnaissance?.urlFiles?.count ?? 0) > 1 {
                fileLabel.text = "\(reconnaissance?.urlFiles?.count ?? 0)" + " Photos"
            }else {
                fileLabel.text = "\(reconnaissance?.urlFiles?.count ?? 0)" + " Photo"
            }
            //comments
            if (reconnaissance?.comments?.count ?? 0) > 1 {
                commentLabel.text = "\(reconnaissance?.comments?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionComments
            }else {
                commentLabel.text = "\(reconnaissance?.comments?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionComment
            }
            //like
            if (reconnaissance?.userLikes?.count ?? 0) > 1 {
                likeLabel.text = "\(reconnaissance?.userLikes?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionLikes
            }else {
                likeLabel.text = "\(reconnaissance?.userLikes?.count ?? 0)" + " " + StringsLinker.RecognitionView.recognitionLike
            }
            // date
            dateLabel.text = convertDate(dateReconnaissance: reconnaissance?.dateCreation ?? "")
            //image

            if let image = reconnaissance?.sender?.urlPhotoProfile  {
            image2.imageFromUrl(urlString: image)
            }else{
            image2.image = UIImage(named: "defaultUser")
            }
            
         
        }
    }
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        cornerView.roundCorners(.allCorners, radius: 10)
        cornerView.dropShadow(color: UIColor.shadowGrayColor)
        image1.roundCorners(.allCorners, radius: 5)
        image2.roundCorners(.allCorners, radius: 5)
        image1.layer.borderWidth = 2
        image2.layer.borderWidth = 2
        image1.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        image2.layer.borderColor = UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1).cgColor
        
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
