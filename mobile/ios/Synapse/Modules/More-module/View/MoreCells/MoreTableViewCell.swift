//
//  MoreTableViewCell.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

class MoreTableViewCell: UITableViewCell {

    @IBOutlet weak var titleLabel: UILabel!

    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var moreImage: UIImageView!
    @IBOutlet weak var cardView: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)    }


    
}
