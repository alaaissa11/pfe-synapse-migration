//
//  FilterTableViewCell.swift
//  Synapse
//
//  Created by macbook on 7/6/2022.
//

import UIKit

class FilterTableViewCell: UITableViewCell {

    @IBOutlet weak var label: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }


    
}
