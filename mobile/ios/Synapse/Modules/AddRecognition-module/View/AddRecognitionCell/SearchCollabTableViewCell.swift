//
//  SearchCollabTableViewCell.swift
//  Synapse
//
//  Created by macbook on 2/6/2022.
//

import UIKit

class SearchCollabTableViewCell: UITableViewCell {

    @IBOutlet weak var textField: UITextField!
    
    var delegate: AddRecognitionDelegate?
    
    var isResetOn = false {
        didSet{
            if isResetOn {
                textField.text = ""
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.roundCorners(.allCorners, radius: 8)
        textField.setLeftPaddingPoints(20)
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
        textField.withImageOnTheRight(image: "search.png", backgroundColor: UIColor.clear)
        textField.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text{
            delegate?.searchTextDidChange(with: text)
        }
    }
}
