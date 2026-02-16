//
//  BadgeDetailsGoalTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/5/2022.
//

import UIKit

class BadgeDetailsGoalTableViewCell: UITableViewCell {

    @IBOutlet weak var iconNameLabel: UILabel!
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 45)
    }
}
