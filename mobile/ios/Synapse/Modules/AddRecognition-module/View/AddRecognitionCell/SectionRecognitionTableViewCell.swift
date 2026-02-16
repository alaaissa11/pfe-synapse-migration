//
//  SectionRecognitionTableViewCell.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit

class SectionRecognitionTableViewCell: UITableViewCell {

    @IBOutlet weak var resetBtn: UIButton!
    @IBOutlet weak var titleLabel: UILabel!
    
    var delegate: AddRecognitionDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none

    }

    @IBAction func resetAction(_ sender: Any) {
        delegate?.didResetTapped()
    }
    
    
}
