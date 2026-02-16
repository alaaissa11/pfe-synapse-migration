//
//  RecoverPasswordViewController.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import UIKit

class RecoverPasswordViewController: UIViewController {
    
    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var sendButton: UIButton!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var recoverPwdTitle: UILabel!
    @IBOutlet weak var recoverPwdSousTitle: UILabel!
    @IBOutlet weak var errorEmail: UILabel!
    
    var presenter: ViewToPresenterRecoverPasswordProtocol?
    var hasValidEmail = false
    lazy var missingError = StringsLinker.RecoverPwdView.recoverPwdMissingError
    lazy var forgotPasswordFailureError = StringsLinker.RecoverPwdView.recoverPwdError
    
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
        recoverPwdTitle.text = StringsLinker.GeneralLabel.recoverPwdTitle
        recoverPwdSousTitle.text = StringsLinker.RecoverPwdView.recoverPwdSousTitle
        errorEmail.text = StringsLinker.errorMessage.emailError
        sendButton.setTitle(StringsLinker.RecoverPwdView.recoverPwdButton, for: .normal)
        loginBtn.setTitle(StringsLinker.GeneralLabel.logInAccount, for: .normal)
    }
    
    func setupUI(){
        sendButton.roundCorners(.allCorners, radius: 8)
        emailTextField.setTextField()
        emailTextField.tag = 103
        emailTextField.delegate = self
        emailTextField.isUserInteractionEnabled = true
        emailTextField.keyboardType = .emailAddress
        errorEmail.isHidden = true
    }
    
    @IBAction func sendBtnAction(_ sender: Any) {
        guard let email = emailTextField.text else { return }
        if  hasValidEmail {
            presenter?.forgotPassword(with: email.lowercased())
        }else {
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: missingError)
        }
    }
    
    @IBAction func loginAction(_ sender: Any) {
        presenter?.showloginView()
    }
}

extension RecoverPasswordViewController: PresenterToViewRecoverPasswordProtocol {
    func forgotPasswordSucceded() {
        let code = String(presenter?.getCode() ?? 0)
        let reset = ResetPassword.init(emailUser: emailTextField.text, genCode: code, defaultPassword: false)
        presenter?.showVerificationCodeView(with: reset)
    }
    
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func showError() {
        self.hideHUD()
    }
    
    func forgotPasswordFailure(error: String) {
        self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: forgotPasswordFailureError)
    }
}


extension RecoverPasswordViewController: UITextFieldDelegate {
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch textField.tag {
        case 103 :
            if textField.text?.isValidEmail() ?? false {
                hasValidEmail = true
                errorEmail.isHidden = true
                textField.setTextField()
            } else {
                hasValidEmail = false
                errorEmail.isHidden = false
                textField.setErrorTextField()
            }
        default:
            print("error")
        }
    }
}
