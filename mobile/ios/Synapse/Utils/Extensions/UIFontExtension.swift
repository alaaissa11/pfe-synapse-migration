//
//  UIFontExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 7/2/2022.
//

import UIKit

extension UIFont {
    class func applyFont(font: FontEnum, size: CGFloat) -> UIFont {
        return UIFont(name: font.rawValue, size: size)!
    }
}
