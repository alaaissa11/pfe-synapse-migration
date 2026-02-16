//
//  BadgeSwitcherTableViewCell.swift
//  Synapse
//
//  Created by macbook on 31/5/2022.
//

import UIKit

class BadgeSwitcherTableViewCell: UITableViewCell {

    var delegate: SetGoalDelegate?

    @IBOutlet weak var badgeSwitch: UISwitch!
    @IBOutlet weak var badgeName: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        badgeSwitch.transform = CGAffineTransform(scaleX: 0.75, y: 0.75)
        badgeSwitch.addTarget(self, action: #selector(stateChanged), for: UIControl.Event.valueChanged)
    }
    
    @objc func stateChanged(switchState: UISwitch) {
        let color = badgeSwitch.isOn ? UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1) : UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
        badgeSwitch.setOn(badgeSwitch.isOn, animated:true)
        badgeSwitch.thumbTintColor = color
        delegate?.didSelectBadge(badge: badgeSwitch.isOn)
   }


}
