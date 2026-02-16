//
//  UINavigationBarExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 14/2/2022.
//

import UIKit

extension UINavigationBar {
    func setNavigationBarBorderColor(_ color:UIColor) {
        shadowImage = color.shadowImage()
        for constraint in self.constraints {
            constraint.priority = UILayoutPriority(200)
        }
    }
}
