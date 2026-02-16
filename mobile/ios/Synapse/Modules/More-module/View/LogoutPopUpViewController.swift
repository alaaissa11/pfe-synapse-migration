//
//  LogoutPopUpViewController.swift
//  Synapse
//
//  Created by macbook on 3/7/2022.
//

import UIKit

class LogoutPopUpViewController: UIViewController {

    
    var delegate: LogoutPopUpDelegate?

    @IBOutlet weak var sousTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var yesBtn: UIButton!
    @IBOutlet weak var noBtn: UIButton!
    @IBOutlet weak var cardView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUi()
        setupLanguage()
    }
    
    func setupLanguage(){
        titleLabel.text = StringsLinker.MoreView.logout
        sousTitleLabel.text = StringsLinker.MoreView.logoutMessage
        yesBtn.setTitle(StringsLinker.GeneralButton.yesButton, for: .normal)
        noBtn.setTitle(StringsLinker.GeneralButton.noButton, for: .normal)

    }
    
    func setupUi(){
        cardView.roundCorners(.allCorners, radius: 10)
        yesBtn.roundCorners(.allCorners, radius: 4)
        noBtn.roundCorners(.allCorners, radius: 4)
        noBtn.layer.borderWidth = 1
        noBtn.layer.borderColor = UIColor(red: 217.0 / 255.0, green: 217.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
    }

    @IBAction func yesAction(_ sender: Any) {
        delegate?.confirmation(confirmation: true)
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func noAction(_ sender: Any) {
        delegate?.confirmation(confirmation: false)
        dismiss(animated: true, completion: nil)
    }
}
