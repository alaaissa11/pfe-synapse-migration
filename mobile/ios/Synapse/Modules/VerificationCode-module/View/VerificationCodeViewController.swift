//
//  VerificationCodeViewController.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 25/5/2022.
//

import UIKit

class VerificationCodeViewController: UIViewController {
    
    weak var presenter : ViewToPresenterVerificationCodeProtocol?
    var hasValidCode = true
    lazy var missingError = StringsLinker.VerificationCodeView.missingCodeError
    lazy var verificationFailureError = StringsLinker.VerificationCodeView.verifCodeError
    
    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var verificationSousTitleLabel: UILabel!
    @IBOutlet weak var verificationTitleLabel: UILabel!
    @IBOutlet weak var errorCode: UILabel!
    @IBOutlet weak var verificationCodeTextField: UITextField!
    @IBOutlet weak var verifyBtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupLanguage()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    func setupLanguage(){
        verificationTitleLabel.text = StringsLinker.GeneralLabel.recoverPwdTitle
        verificationSousTitleLabel.text = StringsLinker.VerificationCodeView.verifCodeSousTitle
        errorCode.text = StringsLinker.VerificationCodeView.missingCodeFieldError
        verifyBtn.setTitle(StringsLinker.VerificationCodeView.verifCodeButton, for: .normal)
        loginBtn.setTitle(StringsLinker.GeneralLabel.logInAccount, for: .normal)
        verificationCodeTextField.placeholder = StringsLinker.VerificationCodeView.verifCodeTextField
        errorCode.text = StringsLinker.VerificationCodeView.missingCodeError

    }
    func setupUI(){
        verifyBtn.roundCorners(.allCorners, radius: 8)
        verificationCodeTextField.setTextField()
        verificationCodeTextField.tag = 104
        verificationCodeTextField.delegate = self
        verificationCodeTextField.isUserInteractionEnabled = true
        verificationCodeTextField.keyboardType = .numberPad
        errorCode.isHidden = true
    }
    
    @IBAction func loginAction(_ sender: Any) {
        presenter?.showloginView()
    }
    
    @IBAction func verifyBtnAction(_ sender: Any) {
        if hasValidCode{
            let code = verificationCodeTextField.text ?? ""
            if let reset = presenter?.getCode(), code == reset.genCode {
                showHud()
                presenter?.showResetPwdView(with: reset)
                hideHUD()
            }
            else{
                self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.VerificationCodeView.verifCodeError)
            }
        }else{
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.VerificationCodeView.missingCodeFieldError)
        }
    }
}

extension VerificationCodeViewController: UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        let isValide = !(textField.text?.isEmpty ?? true)
        hasValidCode = !isValide
        errorCode.isHidden = !isValide
        isValide ? textField.setTextField() : textField.setErrorTextField()
    }
}
