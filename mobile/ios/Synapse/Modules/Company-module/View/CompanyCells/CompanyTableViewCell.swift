//
//  CompanyTableViewCell.swift
//  Synapse
//
//  Created by macbook on 28/7/2022.
//

import UIKit

class CompanyTableViewCell: UITableViewCell {
    
    @IBOutlet weak var companyImage: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    
    var company: Company? {
        didSet{
            nameLabel.text = company?.name ?? ""
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 4)
        cardView.dropShadow(color: UIColor.shadowGrayColor)
    }
}
