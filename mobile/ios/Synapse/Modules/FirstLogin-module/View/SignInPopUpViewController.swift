//
//  SignInPopUpViewController.swift
//  Synapse
//
//  Created by macbook on 5/7/2022.
//

import UIKit

class SignInPopUpViewController: UIViewController {
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var signInBtn: UIButton!
    @IBOutlet weak var cardView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUi()
        setupLanguage()
    }
    
    var delegate: FirstLoginPopUpDelegate?
    
    func setupLanguage(){
        titleLabel.text = StringsLinker.PopUpLoginView.popUpLoginTitle
        signInBtn.setTitle(StringsLinker.LoginView.loginTitle, for: .normal)
    }
    
    func setupUi(){
        cardView.roundCorners(.allCorners, radius: 10)
        signInBtn.roundCorners(.allCorners, radius: 4)
    }
    
    @IBAction func signInAction(_ sender: Any) {
        delegate?.confirmation(confirmation: true)
        dismiss(animated: true, completion: nil)
    }
}
