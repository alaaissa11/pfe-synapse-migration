//
//  SectionHomeTableViewCell.swift
//  Synapse
//
//  Created by macbook on 12/5/2022.
//

import UIKit

class SectionHomeTableViewCell: UITableViewCell {
    @IBOutlet weak var titleSection: UILabel!
    
    @IBOutlet weak var seeMoreBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        seeMoreBtn.roundCorners(.allCorners, radius: 4)
    }

    func setCommentSectionUI(){
        self.titleSection.text = StringsLinker.DetailsGoals.comments
        self.titleSection.textColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1)
        self.titleSection.font = UIFont(name: "Geoma Regular Demo", size: 16.0)
    }
}
