//
//  EndGoalPopupViewController.swift
//  Synapse
//
//  Created by macbook on 30/6/2022.
//

import UIKit

class EndGoalPopupViewController: UIViewController {
    
    var delegate: EndGoalDelegate?
    
    @IBOutlet weak var recompenseQuestionLabel: UILabel!
    @IBOutlet weak var questionLabel: UILabel!
    @IBOutlet weak var recompenseLabel: UILabel!
    @IBOutlet weak var recompenseSwitch: UISwitch!
    @IBOutlet weak var noBtn: UIButton!
    @IBOutlet weak var yesBtn: UIButton!
    @IBOutlet weak var cardView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUi()
    }
    
    func setupUi(){
        cardView.roundCorners(.allCorners, radius: 10)
        yesBtn.roundCorners(.allCorners, radius: 4)
        noBtn.roundCorners(.allCorners, radius: 4)
        noBtn.layer.borderWidth = 1
        noBtn.layer.borderColor = UIColor(red: 217.0 / 255.0, green: 217.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
        recompenseSwitch.transform = CGAffineTransform(scaleX: 0.75, y: 0.75)
        recompenseSwitch.addTarget(self, action: #selector(stateChanged), for: UIControl.Event.valueChanged)
        noBtn.setTitle(StringsLinker.GeneralButton.noButton, for: .normal)
        yesBtn.setTitle(StringsLinker.GeneralButton.yesButton, for: .normal)
        questionLabel.text = StringsLinker.DetailsGoals.detailsGoalsPopUp
        recompenseQuestionLabel.text = StringsLinker.DetailsGoals.detailsGoalsPopUpQuestion
    }
    
    @objc func stateChanged(switchState: UISwitch) {
        if recompenseSwitch.isOn {
            recompenseLabel.text = StringsLinker.GeneralButton.yesButton
            recompenseSwitch.setOn(true, animated:true)
            recompenseSwitch.thumbTintColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1)
            delegate?.recompenseDidChange(recompense: true)
        } else {
            recompenseLabel.text = StringsLinker.GeneralButton.noButton
            recompenseSwitch.setOn(false, animated:true)
            recompenseSwitch.thumbTintColor = UIColor(red: 205.0 / 255.0, green: 212.0 / 255.0, blue: 217.0 / 255.0, alpha: 1)
            delegate?.recompenseDidChange(recompense: false)
        }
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
