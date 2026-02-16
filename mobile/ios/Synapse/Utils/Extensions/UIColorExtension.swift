//
//  UIColorExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 7/2/2022.
//

import UIKit

extension UIColor {
    
    @nonobjc class var navyBlueColor: UIColor {
        return UIColor(red: 3.0 / 255.0, green: 46.0 / 255.0, blue: 60.0 / 255.0, alpha: 1)
    }
    
    @nonobjc class var segmentUnselectedColor: UIColor {
        return UIColor(red: 141.0 / 255.0, green: 152.0 / 255.0, blue: 169.0 / 255.0, alpha: 1.0)
    }
    
    @nonobjc class var deepBlue: UIColor {
        return UIColor(red: 0.07, green: 0.36, blue: 0.87, alpha: 1.00)
    }
    
    @nonobjc class var deepGreen: UIColor {
        return UIColor(red: 0.01, green: 0.70, blue: 0.70, alpha: 1.00)
    }
    
    @nonobjc class var urus: UIColor {
        return UIColor(red: 1.00, green: 0.81, blue: 0.00, alpha: 1.00)
    }
    
    @nonobjc class var melitaryBlue: UIColor {
        return UIColor(red: 0.09, green: 0.31, blue: 0.44, alpha: 1.00)
    }
    
    @nonobjc class var greenish: UIColor {
        return UIColor(red: 0.02, green: 0.63, blue: 0.61, alpha: 1.00)
    }
    @nonobjc class var shadowGrayColor: UIColor {
        return UIColor(red: 0.92, green: 0.92, blue: 0.92, alpha: 1.00)

    }
    @nonobjc class var topGradiantColor: UIColor {
        return UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0)
    }
    @nonobjc class var bottomGradiantColor: UIColor {
        return UIColor(red: 1.0 / 255.0, green: 89.0 / 255.0, blue: 89.0 / 255.0, alpha: 1.0)
    }
    
    @nonobjc class var orangina: UIColor {
        return UIColor(red: 0.97, green: 0.46, blue: 0.12, alpha: 1.00)
    }
    
    @nonobjc class var lightBlue: UIColor {
        return UIColor(red: 0.00, green: 0.66, blue: 0.95, alpha: 1.00)
    }
    
    @nonobjc class var cyan: UIColor {
        return UIColor(red: 0.00, green: 0.74, blue: 0.83, alpha: 1.00)
    }
    
    @nonobjc class var appGreen: UIColor {
        return UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1.0)
    }
    
    @nonobjc class var appLightGreen: UIColor {
        return UIColor(red: 0.55, green: 0.76, blue: 0.33, alpha: 1.00)
    }
    
    @nonobjc class var amber: UIColor {
        return UIColor(red: 1.00, green: 0.75, blue: 0.18, alpha: 1.00)
    }
    
    @nonobjc class var blueGray: UIColor {
        return UIColor(red: 0.38, green: 0.49, blue: 0.54, alpha: 1.00)
    }
    
    func shadowImage() -> UIImage {
        UIGraphicsBeginImageContext(CGSize(width: 1, height: 1))
        let ctx = UIGraphicsGetCurrentContext()!
        self.setFill()
        ctx.fill(CGRect(x: 0, y: 0, width: 1, height: 1))
        let image = UIGraphicsGetImageFromCurrentImageContext()!
        UIGraphicsEndImageContext()
        return image
    }
}
