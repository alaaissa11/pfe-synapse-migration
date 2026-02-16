//
//  PointsToAddTableViewCell.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class PointsToAddTableViewCell: UITableViewCell {

    @IBOutlet weak var textField: UITextField!
    
    var delegate: AddRecognitionDetailsDelegate?
    @IBOutlet weak var minusBtn: UIButton!
    @IBOutlet weak var plusBtn: UIButton!
    @IBOutlet weak var slider: UISlider!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        textField.setLeftPaddingPoints(20)
        textField.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .allEvents)
        slider.maximumValue = Float(SessionManager.shared.connectedUserPoint?.giftedPointsSum ?? 0)
        
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        if let text = textField.text, let points = Int(text){
            delegate?.pointsDidChange(points: points)
        }
    }
    @IBAction func minusBtnAction(_ sender: Any) {
        let points = Int(textField.text ?? "0") ?? 0
        if points > 0 {
            slider.value = Float(points)
            textField.text = "\(points - 1)"
            delegate?.pointsDidChange(points: points - 1)
        }
        
    }
    @IBAction func plusBtnAction(_ sender: Any) {
        let points = Int(textField.text ?? "0") ?? 0
        if points < SessionManager.shared.connectedUserPoint?.giftedPointsSum ?? 0 {
            slider.value = Float(points)
            textField.text = "\(points + 1)"
            delegate?.pointsDidChange(points: points + 1)
        }
        
    }
    @IBAction func sliderDidChange(_ sender: UISlider) {
        textField.text = "\(Int(slider.value))"
        delegate?.pointsDidChange(points: Int(slider.value))
    }
    
    
}
