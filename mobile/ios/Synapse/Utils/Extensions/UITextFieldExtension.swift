//
//  UITextFieldExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 7/2/2022.
//

import UIKit

extension UITextField {
    func withImageOnTheRight(image: String, backgroundColor : UIColor){
        let mainView = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 34))
        mainView.layer.cornerRadius = 5

        let view = UIView(frame: CGRect(x: 0, y: 0, width: 40, height: 34))
        view.backgroundColor = backgroundColor
        view.clipsToBounds = true
        view.roundCorners([.topRight, .bottomRight], radius: 6)
        mainView.addSubview(view)

        let imageView = UIImageView(image: UIImage(named: image))
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 0, y: 2, width: 24, height: 24)
        view.addSubview(imageView)

        self.rightViewMode = .always
        self.rightView = mainView
        
    }
    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
    func setRightPaddingPoints(_ amount:CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: self.frame.size.height))
        self.rightView = paddingView
        self.rightViewMode = .always
    }
 
    func withImageOnTheLeft(image: String){
        let mainView = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 48))

        let view = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 48))
        view.backgroundColor = .clear
        view.clipsToBounds = true
        mainView.addSubview(view)

        let imageView = UIImageView(image: UIImage(named: image))
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 15, y: 15, width: 18, height: 18)
        view.addSubview(imageView)

        self.leftViewMode = .always
        self.leftView = mainView
        
    }
    func withImageAvatarOnTheLeft(image: UIImageView){
        let mainView = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 48))

        let view = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 48))
        view.backgroundColor = .clear
        view.clipsToBounds = true
        mainView.addSubview(view)

        let imageView = image
        imageView.contentMode = .scaleAspectFit
        imageView.roundCorners(.allCorners, radius: 1)
        imageView.frame = CGRect(x: 15, y: 15, width: 18, height: 18)
        view.addSubview(imageView)

        self.leftViewMode = .always
        self.leftView = mainView
        
    }
    func withImageOnTheRight(image: String){
        let mainView = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 48))

        let view = UIView(frame: CGRect(x: 0, y: 0, width: 50, height: 48))
        view.backgroundColor = .clear
        view.clipsToBounds = true
        mainView.addSubview(view)

        let imageView = UIImageView(image: UIImage(named: image))
        imageView.contentMode = .scaleAspectFit
        imageView.frame = CGRect(x: 15, y: 15, width: 18, height: 18)
        view.addSubview(imageView)

        self.rightViewMode = .always
        self.rightView = mainView
        
    }
    func setAlertWith(message: String) {
        self.text = ""
        self.layer.borderColor = UIColor.red.cgColor
        self.layer.borderWidth = 0.5
        self.placeholder = message
    }
    func setErrorTextField() {
        self.layer.borderColor = UIColor.red.cgColor
        self.layer.borderWidth = 0.5
    }
    func setTextField() {
        self.roundCorners(.allCorners, radius: 8)
        self.setLeftPaddingPoints(20)
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
    }
    func setInputViewDatePicker(target: Any, selector: Selector) {
        // Create a UIDatePicker object and assign to inputView
        let screenWidth = UIScreen.main.bounds.width
        let datePicker = UIDatePicker(frame: CGRect(x: 0, y: 0, width: screenWidth, height: 216))//1
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        } else {
            // Fallback on earlier versions
        }
        datePicker.datePickerMode = .date //2
        self.inputView = datePicker //3
        
        // Create a toolbar and assign it to inputAccessoryView
        let toolBar = UIToolbar(frame: CGRect(x: 0.0, y: 0.0, width: screenWidth, height: 44.0)) //4
        toolBar.isTranslucent = false
        
        let flexible = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil) //5
        let cancel = UIBarButtonItem(title: "Cancel", style: .plain, target: nil, action: #selector(tapCancel)) // 6
        let barButton = UIBarButtonItem(title: "Done", style: .done, target: target, action: selector) //7
        barButton.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.navyBlueColor], for: .normal)
        cancel.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.navyBlueColor], for: .normal)
        toolBar.setItems([cancel, flexible, barButton], animated: false) //8
        toolBar.tintColor = .navyBlueColor
        self.inputAccessoryView = toolBar //9
        
    }
    
    @objc func tapCancel() {
        self.resignFirstResponder()
    }
}

