//
//  PointsTableViewCell.swift
//  Synapse
//
//  Created by macbook on 17/5/2022.
//

import UIKit

class PointsTableViewCell: UITableViewCell {

    @IBOutlet weak var spendLabel: UILabel!
    @IBOutlet weak var giveLabel: UILabel!
    @IBOutlet weak var pointToSpendLabel: UILabel!
    @IBOutlet weak var pointToGiveLabel: UILabel!
    @IBOutlet weak var cardView2: UIView!
    @IBOutlet weak var cardView1: UIView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupUI()
    }

    func setupUI(){
        cardView1.roundCorners(.allCorners, radius: 7)
        cardView2.roundCorners(.allCorners, radius: 7)
        spendLabel.text = StringsLinker.ProfilView.profilSpend
        giveLabel.text = StringsLinker.ProfilView.profilGive

    }
  
    
}
