//
//  LoginViewController.swift
//  Synapse
//
//  Created by Alaeddine Houas on 13/5/2022.
//

import UIKit

class LoginViewController: UIViewController {
    
    var presenter: ViewToPresenterLoginProtocol?
    // MARK: - Private properties -
    private var hasValidEmail = false
    private var hasValidPassword = true
    private lazy var missingError = StringsLinker.errorMessage.missingFieldsError
    private lazy var loginFailureError = StringsLinker.LoginView.loginError
    
    
    @IBOutlet weak var signInSousTitleLabel: UILabel!
    @IBOutlet weak var signInTitleLabel: UILabel!
    @IBOutlet weak var loginButton: UIButton!
    @IBOutlet weak var forgetPwdLabel: UILabel!
    
    @IBOutlet weak var errorPwd: UILabel!
    @IBOutlet weak var errorEmail: UILabel!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var pwdTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupLanguage()
        setUpUIViews()
    }
    
    func setupLanguage(){
        forgetPwdLabel.text = StringsLinker.LoginView.forgetPwd
        signInTitleLabel.text = StringsLinker.LoginView.loginTitle
        signInSousTitleLabel.text = StringsLinker.LoginView.loginSousTitle
        errorPwd.text = StringsLinker.errorMessage.passwordError
        errorEmail.text = StringsLinker.errorMessage.emailError
        pwdTextField.placeholder = StringsLinker.GeneralTextField.passwordField
        loginButton.setTitle(StringsLinker.GeneralButton.loginButton, for: .normal)
    }
    
    func setUpUIViews(){
        let labelTap = UITapGestureRecognizer(target: self, action: #selector(self.forgetPwdAction(_:)))
        forgetPwdLabel.isUserInteractionEnabled = true
        forgetPwdLabel.addGestureRecognizer(labelTap)
        loginButton.roundCorners(.allCorners, radius: 8)
        emailTextField.setTextField()
        pwdTextField.setTextField()
        emailTextField.tag = 100
        pwdTextField.tag = 101
        
        emailTextField.delegate = self
        pwdTextField.delegate = self
        
        emailTextField.isUserInteractionEnabled = true
        pwdTextField.isUserInteractionEnabled = true
        emailTextField.keyboardType = .emailAddress
        pwdTextField.isSecureTextEntry = true
        
        errorPwd.isHidden = true
        errorEmail.isHidden = true
    }
    
    
    @objc func forgetPwdAction(_ sender: UITapGestureRecognizer) {
        presenter?.showRecoverPwdView()
    }
    @IBAction func loginBtn(_ sender: Any) {
        guard let email = emailTextField.text else { return }
        guard let pwd = pwdTextField.text else { return }
        if hasValidPassword && hasValidEmail {
            loginButton.isEnabled = false
            showHud()
            presenter?.login(email.lowercased(), password: pwd)
            hideHUD()
        }else {
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: missingError)
        }
    }
}

extension LoginViewController: PresenterToViewLoginProtocol {
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func showError() {
        self.hideHUD()
    }
    
    func loginSucceeded() {
        if SessionManager.shared.connectedAuthUser?.userModel?.firstLogin == false{
            if SessionManager.shared.connectedAuthUser?.listCompany?.count == 1 {
                if let selected = SessionManager.shared.connectedAuthUser?.listCompany?.first{
                    SessionManager.shared.saveSelectedCompany(company: selected)
                    if let user = selected.user {
                        SessionManager.shared.saveConnectedUser(user: user)
                    }
                }
                self.navigationController?.pushViewController(TabBarController(), animated: true)
            }else if SessionManager.shared.connectedAuthUser?.listCompany?.count == 0{
                self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: loginFailureError)
            }else{
                presenter?.showCompanyView(with: SessionManager.shared.connectedAuthUser?.listCompany ?? [])
            }
        }else{
            let reset = ResetPassword.init(emailUser: emailTextField.text, genCode: pwdTextField.text, defaultPassword: true)
            presenter?.showResetPwdView(with: reset)
            
        }
    }
    
    func loginFailure(error: String) {
        loginButton.isEnabled = true
        self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: error)
    }
    
}


extension LoginViewController: UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch textField.tag {
        case 100 :
            let isValidEmail = textField.text?.isValidEmail() ?? false
            hasValidEmail = isValidEmail
            errorEmail.isHidden = isValidEmail
            isValidEmail ? textField.setTextField() : textField.setErrorTextField()
        case 101 :
            let isEmptyField = textField.text?.isEmpty ?? true
            hasValidPassword = !isEmptyField
            errorPwd.isHidden = !isEmptyField
            isEmptyField ? textField.setErrorTextField() : textField.setTextField()
        default:
            print("error")
        }
    }
}
