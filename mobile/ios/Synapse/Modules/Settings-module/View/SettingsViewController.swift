//
//  SettingsViewController.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

protocol SettingsDelegate{
    func didChangeSelect(nbrHour: Int)
}

class SettingsViewController: UIViewController {
    
    var presenter: ViewToPresenterSettingsProtocol?
    private var nbr: Int = 0
    
    @IBOutlet weak var sousTitle: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var switchNotif: UISwitch!
    @IBOutlet weak var label: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        switchNotif.transform = CGAffineTransform(scaleX: 0.75, y: 0.75)
        switchNotif.addTarget(self, action: #selector(stateChanged), for: UIControl.Event.valueChanged)
        sousTitle.text = StringsLinker.SettingsView.settingsLabel
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.MoreView.settings)
        if SessionManager.shared.notificationOff?.isOn == true {
            label.text = "On"
            switchNotif.setOn(true, animated:true)
            switchNotif.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
        }else {
            switchNotif.setOn(false, animated:true)
            switchNotif.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
            guard let nbHours = SessionManager.shared.notificationOff?.nbrHour else {
                return
            }
            updateLabelText(with: nbHours)
        }
    }
    
    @objc func stateChanged(switchState: UISwitch) {
        if switchNotif.isOn == false {
            let storyboard: UIStoryboard = UIStoryboard(name: "Settings", bundle: nil)
            let vc  = storyboard.instantiateViewController(withIdentifier: "SettingsPopUpViewController") as!
            SettingsPopUpViewController
            vc.modalPresentationStyle = .overCurrentContext
            vc.modalTransitionStyle = .crossDissolve
            vc.delegate = self
            present(vc, animated: true)
        }else {
            label.text = "On"
            switchNotif.setOn(true, animated:true)
            nbr = 0
            switchNotif.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
            let endMute1 = Calendar.current.date(byAdding: .hour, value: -1, to: Date())!
            var notifcation = Settings(endMute: formatter.string(from: endMute1), startMute: formatter.string(from: date), isOn: true, nbrHour: 0)
            presenter?.updateStatutUser(formatter.string(from: endMute1), endMute: formatter.string(from: endMute1) )
            SessionManager.shared.saveNotificationOff(notif: notifcation)

        }
    }
    
    func updateLabelText(with nbHours:Int){
        var labelText = "Off ( "
        labelText += nbHours == 100 ? StringsLinker.SettingsView.until : nbHours > 1 ? ("\(nbHours)" + StringsLinker.SettingsView.hours) : ("\(nbHours)" + StringsLinker.SettingsView.hour )
        labelText += " )"
        label.text = labelText
    }
}

extension SettingsViewController: SettingsDelegate{
    func didChangeSelect(nbrHour: Int) {
        nbr = nbrHour
        let date = Date()
        print(date)
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
        var notifcation = Settings()
        if (nbr > 0) && (nbr < 100) {
            let endMute = Calendar.current.date(byAdding: .hour, value: nbr, to: Date())!
            notifcation = Settings(endMute: formatter.string(from: endMute), startMute: formatter.string(from: date), isOn: false, nbrHour: nbr)
            presenter?.updateStatutUser(formatter.string(from: date), endMute: formatter.string(from: endMute))
        }else if nbr == 100  {
            let endMuteUntil = Calendar.current.date(byAdding: .year, value: 1, to: Date())!
            notifcation = Settings(endMute: formatter.string(from: endMuteUntil), startMute: formatter.string(from: date), isOn: false, nbrHour: nbr)
            presenter?.updateStatutUser(formatter.string(from: date), endMute: formatter.string(from: endMuteUntil))
        }else if nbr == 0{
            switchNotif.setOn(true, animated:true)
            label.text = "On"
            switchNotif.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            let endMute1 = Calendar.current.date(byAdding: .hour, value: -1, to: Date())!
            var notifcation = Settings(endMute: formatter.string(from: endMute1), startMute: formatter.string(from: date), isOn: true, nbrHour: 0)
            presenter?.updateStatutUser(formatter.string(from: endMute1), endMute: formatter.string(from: endMute1) )
        }
        SessionManager.shared.saveNotificationOff(notif: notifcation)
    }
}

extension SettingsViewController: PresenterToViewSettingsProtocol {
    func updateStatutUserSucceeded() {
        self.hideHUD()
        if nbr > 0{
        switchNotif.setOn(false, animated:true)
        switchNotif.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
        updateLabelText(with: nbr)
        }
    }
    
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func reloadData() {
    }
    
    func showError() {
        self.hideHUD()
    }
}
