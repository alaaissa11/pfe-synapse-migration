//
//  AddRecognitionCommentTableViewCell.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class AddRecognitionCommentTableViewCell: UITableViewCell {

    @IBOutlet weak var previewTitleLabel: UILabel!
    @IBOutlet weak var visibilityTitleLabel: UILabel!
    @IBOutlet weak var previewLabel: UILabel!
    @IBOutlet weak var visibilityLabel: UILabel!
    @IBOutlet weak var previewSwitch: UISwitch!
    @IBOutlet weak var publicPostSwitch: UISwitch!
    @IBOutlet weak var textField: UITextField!
    
    var delegate: AddRecognitionDetailsDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.setLeftPaddingPoints(20)
        textField.setRightPaddingPoints(20)
        textField.layer.sublayerTransform = CATransform3DMakeTranslation(0, 10, 0)
        textField.layer.borderWidth = 1
        textField.layer.borderColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
        textField.roundCorners(.allCorners, radius: 8)
        textField.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
        previewSwitch.transform = CGAffineTransform(scaleX: 0.75, y: 0.75)
        publicPostSwitch.transform = CGAffineTransform(scaleX: 0.75, y: 0.75)

        previewTitleLabel.text = StringsLinker.RecognitionView.recognitionPreview
       visibilityTitleLabel.text = StringsLinker.AddRecognitionView.addRecognitionVisibility
        
        previewSwitch.addTarget(self, action: #selector(stateChangedVisibility), for: UIControl.Event.valueChanged)
        publicPostSwitch.addTarget(self, action: #selector(stateChanged), for: UIControl.Event.valueChanged)
    }
  

    @objc func stateChanged(switchState: UISwitch) {
        if publicPostSwitch.isOn {
            visibilityLabel.text = StringsLinker.AddRecognitionView.addRecognitionVisible
            publicPostSwitch.setOn(true, animated:true)
            publicPostSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            delegate?.isVisibleDidChange(status: true)
        } else {
            visibilityLabel.text = StringsLinker.AddRecognitionView.addRecognitionNotVisible
            publicPostSwitch.setOn(false, animated:true)
            publicPostSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
            delegate?.isVisibleDidChange(status: false)
        }
   }
    @objc func stateChangedVisibility(switchState: UISwitch) {
        if previewSwitch.isOn {
            previewLabel.text = StringsLinker.AddRecognitionView.addRecognitionPreviewShowLabel
            previewSwitch.setOn(true, animated:true)
            previewSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            delegate?.showPreviewDidChange(status: true)
        } else {
            previewLabel.text = StringsLinker.AddRecognitionView.addRecognitionPreview
            previewSwitch.setOn(false, animated:true)
            previewSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
            delegate?.showPreviewDidChange(status: false)
        }
   }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text{
            delegate?.commentDidChange(text: text)
        }
    }
    
}
