//
//  CollaborateurTableViewCell.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class CollaborateurTableViewCell: UITableViewCell {
    
    var delegate: AddRecognitionDelegate?

   
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var usernameLabel: UILabel!
    @IBOutlet weak var profilBtn: UIButton!
    @IBOutlet weak var emailLabel: UILabel!
    
    
    private var task: URLSessionDataTask?
     override func prepareForReuse() {
         super.prepareForReuse()
         task?.cancel()
         task = nil
     }
    
    var collab: User?{
        didSet{
            usernameLabel.text = "\(collab?.prenom ?? "") \(collab?.nom ?? "")"
            emailLabel.text = collab?.email ?? ""
            if (collab?.photoProfile != "") && (collab?.photoProfile != nil)  {
            let image = collab?.photoProfile ?? ""
            avatarImageView.imageFromUrl(urlString: image)
            }else{
            avatarImageView.image = UIImage(named: "defaultUser")
            }
        }
    }
    
    var isSelectedCollab = false {
        didSet{
            cardView.backgroundColor = isSelectedCollab ?  UIColor(red: 255.0 / 255.0, green: 225.0 / 255.0, blue: 106.0 / 255.0, alpha: 1) : .white
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupUI()
    }
    
    func setupUI(){
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        avatarImageView.roundCorners(.allCorners, radius:6 )
        avatarImageView.layer.borderWidth = 2
        avatarImageView.layer.borderColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1).cgColor
        profilBtn.roundCorners(.allCorners, radius: 4)
        profilBtn.setTitle(StringsLinker.ProfilView.profilTitle, for: .normal)
    }

    @IBAction func profilAction(_ sender: Any) {
        if let collab = collab {
            delegate?.didSelect(collab: collab)
        }
    }
    
}
