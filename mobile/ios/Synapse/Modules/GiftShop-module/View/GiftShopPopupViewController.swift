//
//  GiftShopPopupViewController.swift
//  Synapse
//
//  Created by macbook on 23/6/2022.
//

import UIKit

class GiftShopPopupViewController: UIViewController {

    @IBOutlet weak var sousTitleLabel: UILabel!
    @IBOutlet weak var noBtn: UIButton!
    @IBOutlet weak var yesBtn: UIButton!
    @IBOutlet weak var cardView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUi()
    }
    
    var delegate: GiftPopUpDelegate?

    func setupUi(){
        cardView.roundCorners(.allCorners, radius: 10)
        yesBtn.roundCorners(.allCorners, radius: 4)
        noBtn.roundCorners(.allCorners, radius: 4)
        noBtn.layer.borderWidth = 1
        noBtn.layer.borderColor = UIColor(red: 217.0 / 255.0, green: 217.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
        noBtn.setTitle(StringsLinker.GeneralButton.noButton, for: .normal)
        yesBtn.setTitle(StringsLinker.GeneralButton.yesButton, for: .normal)
        sousTitleLabel.text = StringsLinker.GiftshopView.GiftMessage
    }

    
    @IBAction func noAction(_ sender: Any) {
        delegate?.confirmation(confirmation: false)
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func yesAction(_ sender: Any) {
        delegate?.confirmation(confirmation: true)
        dismiss(animated: true, completion: nil)
    }
}
