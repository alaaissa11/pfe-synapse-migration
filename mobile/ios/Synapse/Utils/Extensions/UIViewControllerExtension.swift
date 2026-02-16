//
//  UIViewControllerExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 14/2/2022.
//

import UIKit
import MBProgressHUD

extension UIViewController {
    func removeChildFromController() {
        // Just to be safe, we check that this view controller
        // is actually added to a parent before removing it.
        guard parent != nil else {
            return
        }
        
        willMove(toParent: nil)
        view.removeFromSuperview()
        removeFromParent()
    }
    func showAnimate(){
        self.view.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
        self.view.alpha = 0.0;
        UIView.animate(withDuration: 0.25, animations: {
            self.view.alpha = 1.0
            self.view.transform = CGAffineTransform(scaleX: 1.0, y: 1.0)
            
        });
    }
    func removeAnimate(){
        UIView.animate(withDuration: 0.25, animations: {
            self.view.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
            self.view.alpha = 0.0;
            
        }, completion:{(finished : Bool)  in
            if (finished)
            {
                self.willMove(toParent: nil)
                self.view.removeFromSuperview()
                self.removeFromParent()
            }
        });
    }
    func setCustomTitleNavigationBarText(_ text:String, color : UIColor? = .black){
        let titleLabel = UILabel(frame: CGRect(x: 0, y: 0, width: 130, height: 20))
        titleLabel.font = .applyFont(font: .geomaRegularDemo, size: 26)
        titleLabel.textColor = color
        titleLabel.textAlignment = .center
        titleLabel.text = text
        self.navigationItem.titleView = titleLabel
    }
    func showHud() {
        self.hideHUD()
        let hud = MBProgressHUD.showAdded(to: self.view, animated: true)
        hud.mode = MBProgressHUDMode.indeterminate
        hud.backgroundView.style = .solidColor
        hud.show(animated: true)
    }
    
    func hideHUD() {
        MBProgressHUD.hide(for: self.view, animated: true)
    }
    
    func showAlert(with title: String, message: String) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let cancelAction = UIAlertAction(title: StringsLinker.GeneralButton.okButton, style: .cancel, handler: nil)
        alertController.addAction(cancelAction)
        self.present(alertController, animated: true, completion: nil)
    }
 

}

