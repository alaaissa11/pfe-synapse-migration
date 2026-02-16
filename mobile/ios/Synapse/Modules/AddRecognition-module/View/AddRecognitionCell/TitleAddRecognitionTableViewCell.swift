//
//  TitleAddRecognitionTableViewCell.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit

class TitleAddRecognitionTableViewCell: UITableViewCell {
    
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

   
}
