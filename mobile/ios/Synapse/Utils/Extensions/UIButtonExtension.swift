//
//  UIButtonExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 18/2/2022.
//

import UIKit

extension UIButton {
    
    func setSelected() {
        self.backgroundColor = UIColor.white
        self.setTitleColor(UIColor(red: 19.0 / 255.0, green: 93.0 / 255.0, blue: 223.0 / 255.0, alpha: 1.0), for: .normal)
     self.titleLabel?.font = .applyFont(font: .geomaRegularDemo, size: 10)
    }
    
    func setUnselected() {
        self.backgroundColor = UIColor.clear
        self.setTitleColor(UIColor(red: 98.0 / 255.0, green: 98.0 / 255.0, blue: 98.0 / 255.0, alpha: 1.0), for: .normal)
      self.titleLabel?.font = .applyFont(font: .geomaLightDemo, size: 12)
    }
    
    func setSelectedTask() {
        self.backgroundColor = UIColor.white
        self.setTitleColor(UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0), for: .normal)
     self.titleLabel?.font = .applyFont(font: .geomaRegularDemo, size: 8)
    }
    
    func setUnselectedTask() {
        self.backgroundColor = UIColor(red: 19.0 / 255.0, green: 93.0 / 255.0, blue: 223.0 / 255.0, alpha: 1.0)
        self.setTitleColor(UIColor.white, for: .normal)
      self.titleLabel?.font = .applyFont(font: .geomaRegularDemo, size: 8)
    }
}
