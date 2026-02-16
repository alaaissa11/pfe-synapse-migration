//
//  NoDataTableViewCell.swift
//  Synapse
//
//  Created by macbook on 14/7/2022.
//

import UIKit

class NoDataTableViewCell: UITableViewCell {

    @IBOutlet weak var noDataLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }


    
}
