//
//  SettingsPopUpViewController.swift
//  Synapse
//
//  Created by macbook on 6/7/2022.
//

import UIKit

class SettingsPopUpViewController: UIViewController {
    
    var delegate: SettingsDelegate?
    var nbrHour: Int = 0
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var untilSwitch: UISwitch!
    @IBOutlet weak var untilLabel: UILabel!
    @IBOutlet weak var twentyFourHourLabel: UILabel!
    @IBOutlet weak var twentyFourSwitch: UISwitch!
    @IBOutlet weak var threeSwitch: UISwitch!
    @IBOutlet weak var threeHourLabel: UILabel!
    @IBOutlet weak var hourSwitch: UISwitch!
    @IBOutlet weak var hourLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var saveBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupLanguage()
    }
    
    func setupLanguage(){
        saveBtn.setTitle(StringsLinker.GeneralButton.saveButton, for: .normal)
        cancelBtn.setTitle(StringsLinker.GeneralButton.cancelButton, for: .normal)
        titleLabel.text = StringsLinker.SettingsView.popupTitle
        hourLabel.text = "1 " + StringsLinker.SettingsView.hour
        threeHourLabel.text = "3 " + StringsLinker.SettingsView.hours
        twentyFourHourLabel.text = "24 " + StringsLinker.SettingsView.hours
        untilLabel.text = StringsLinker.SettingsView.until
    }
    
    func setupUI(){
        cardView.roundCorners(.allCorners, radius: 10)
        saveBtn.roundCorners(.allCorners, radius: 4)
        cancelBtn.roundCorners(.allCorners, radius: 4)
        cancelBtn.layer.borderWidth = 1
        cancelBtn.layer.borderColor = UIColor(red: 217.0 / 255.0, green: 217.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
        hourSwitch.transform = CGAffineTransform(scaleX: 0.65, y: 0.65)
        threeSwitch.transform = CGAffineTransform(scaleX: 0.65, y: 0.65)
        twentyFourSwitch.transform = CGAffineTransform(scaleX: 0.65, y: 0.65)
        untilSwitch.transform = CGAffineTransform(scaleX: 0.65, y: 0.65)
        
        hourSwitch.addTarget(self, action: #selector(stateChangedHour), for: UIControl.Event.valueChanged)
        threeSwitch.addTarget(self, action: #selector(stateChangedThreeHour), for: UIControl.Event.valueChanged)
        twentyFourSwitch.addTarget(self, action: #selector(stateChangedTwentyFourSHour), for: UIControl.Event.valueChanged)
        untilSwitch.addTarget(self, action: #selector(stateChangedUntil), for: UIControl.Event.valueChanged)
        
    }
    
    @objc func stateChangedHour(switchState: UISwitch) {
        if hourSwitch.isOn {
            nbrHour = 1
            hourLabel.alpha = 1
            hourSwitch.setOn(true, animated:true)
            hourSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            threeSwitch.setOn(false, animated:true)
            twentyFourSwitch.setOn(false, animated:true)
            untilSwitch.setOn(false, animated:true)
            threeHourLabel.alpha = 0.5
            twentyFourHourLabel.alpha = 0.5
            untilLabel.alpha = 0.5
        } else {
            hourLabel.alpha = 0.5
            hourSwitch.setOn(false, animated:true)
            hourSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
        }
    }
    
    @objc func stateChangedThreeHour(switchState: UISwitch) {
        if threeSwitch.isOn {
            nbrHour = 3
            threeHourLabel.alpha = 1
            threeSwitch.setOn(true, animated:true)
            threeSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            
            hourSwitch.setOn(false, animated:true)
            twentyFourSwitch.setOn(false, animated:true)
            untilSwitch.setOn(false, animated:true)
            hourLabel.alpha = 0.5
            twentyFourHourLabel.alpha = 0.5
            untilLabel.alpha = 0.5
            
        } else {
            threeHourLabel.alpha = 0.5
            threeSwitch.setOn(false, animated:true)
            threeSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
        }
    }
    
    @objc func stateChangedTwentyFourSHour(switchState: UISwitch) {
        if twentyFourSwitch.isOn {
            nbrHour = 24
            twentyFourHourLabel.alpha = 1
            twentyFourSwitch.setOn(true, animated:true)
            twentyFourSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            
            threeSwitch.setOn(false, animated:true)
            hourSwitch.setOn(false, animated:true)
            untilSwitch.setOn(false, animated:true)
            threeHourLabel.alpha = 0.5
            hourLabel.alpha = 0.5
            untilLabel.alpha = 0.5
            
        } else {
            twentyFourHourLabel.alpha = 0.5
            twentyFourSwitch.setOn(false, animated:true)
            twentyFourSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
        }
    }
    @objc func stateChangedUntil(switchState: UISwitch) {
        if untilSwitch.isOn {
            nbrHour = 100
            untilLabel.alpha = 1
            untilSwitch.setOn(true, animated:true)
            untilSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            
            threeSwitch.setOn(false, animated:true)
            twentyFourSwitch.setOn(false, animated:true)
            hourSwitch.setOn(false, animated:true)
            threeHourLabel.alpha = 0.5
            twentyFourHourLabel.alpha = 0.5
            hourLabel.alpha = 0.5
            
        } else {
            untilLabel.alpha = 0.5
            untilSwitch.setOn(false, animated:true)
            untilSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
        }
    }
    
    @IBAction func saveAction(_ sender: Any) {
        delegate?.didChangeSelect(nbrHour: nbrHour)
        dismiss(animated: true, completion: nil)
    }
    @IBAction func cancelAction(_ sender: Any) {
        delegate?.didChangeSelect(nbrHour: nbrHour)
        dismiss(animated: true, completion: nil)
    }
}
