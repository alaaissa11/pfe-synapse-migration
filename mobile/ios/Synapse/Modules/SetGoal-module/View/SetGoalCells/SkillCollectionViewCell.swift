//
//  SkillCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 22/6/2022.
//

import UIKit

class SkillCollectionViewCell: UICollectionViewCell {
    var skill: Skill?{
        didSet{
            skillImageView.imageFromUrl(urlString: skill?.icon ?? "")
            badgeNameLabel.text = skill?.titre ?? ""
        }
    }
    
    var isSelectedSkill = false {
        didSet{
            cardView.layer.borderColor = isSelectedSkill ?  UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1).cgColor : UIColor.white.cgColor
        }
    }
    
    @IBOutlet weak var badgeNameLabel: UILabel!
    @IBOutlet weak var skillImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        cardView.roundCorners(.allCorners, radius: 30)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
        cardView.layer.borderWidth = 1
        cardView.layer.borderColor = UIColor.white.cgColor
    }
}
