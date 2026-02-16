//
//  PointsTotalTableViewCell.swift
//  Synapse
//
//  Created by macbook on 24/6/2022.
//

import UIKit

class PointsTotalTableViewCell: UITableViewCell {

    @IBOutlet weak var pointsLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }
}
