//
//  FirstLoginViewController.swift
//  Synapse
//
//  Created by macbook on 3/7/2022.
//

import UIKit

protocol FirstLoginPopUpDelegate{
    func confirmation(confirmation: Bool)
}

class FirstLoginViewController: UIViewController {
    
    var presenter: ViewToPresenterFirstLoginProtocol?
    var hasValidPassword = true
    var hasValidConfirmPwd = true
    lazy var missingError = StringsLinker.errorMessage.missingFieldsError
    lazy var resetPwdFailureError = StringsLinker.RecoverPwdView.recoverPwdError
    
    @IBOutlet weak var loginBtn: UIButton!
    @IBOutlet weak var loginToAccountBtn: UIButton!
    @IBOutlet weak var sousTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var errorConfirmPwd: UILabel!
    @IBOutlet weak var errorPwd: UILabel!
    @IBOutlet weak var confirmPasswordTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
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
        titleLabel.text = StringsLinker.NewPasswordView.newPwdTitle
        sousTitleLabel.text = StringsLinker.NewPasswordView.newPwdSousTitle
        errorPwd.text = StringsLinker.NewPasswordView.pwdError
        errorConfirmPwd.text = StringsLinker.NewPasswordView.pwdError
        loginBtn.setTitle(StringsLinker.GeneralButton.loginButton, for: .normal)
        loginToAccountBtn.setTitle(StringsLinker.GeneralLabel.logInAccount, for: .normal)
    }
    
    func setupUI(){
        loginBtn.roundCorners(.allCorners, radius: 8)
        passwordTextField.setTextField()
        confirmPasswordTextField.setTextField()
        passwordTextField.tag = 105
        confirmPasswordTextField.tag = 106
        
        passwordTextField.delegate = self
        confirmPasswordTextField.delegate = self
        
        passwordTextField.isUserInteractionEnabled = true
        confirmPasswordTextField.isUserInteractionEnabled = true
        
        passwordTextField.isSecureTextEntry = true
        confirmPasswordTextField.isSecureTextEntry = true
        
        passwordTextField.keyboardType = .default
        confirmPasswordTextField.keyboardType = .default
        
        errorPwd.isHidden = true
        errorConfirmPwd.isHidden = true
        errorPwd.text = StringsLinker.NewPasswordView.pwdError
        errorConfirmPwd.text = StringsLinker.NewPasswordView.pwdError
    }
    
    @IBAction func loginAction(_ sender: Any) {
        presenter?.showloginView()
    }
    
    @IBAction func newPassword(_ sender: Any) {
        if hasValidPassword && hasValidConfirmPwd {
            if (passwordTextField.text == confirmPasswordTextField.text) {
                presenter?.resetPwdApi(presenter?.code?.emailUser?.lowercased() ?? "",genCode: presenter?.code?.genCode ?? "", newPassword: passwordTextField.text ?? "", defaultPassword: presenter?.code?.defaultPassword ?? false)
            }else{
                self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: resetPwdFailureError)
            }
        }else{
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: missingError)
        }
    }
}

extension FirstLoginViewController: PresenterToViewFirstLoginProtocol {
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func showError() {
        self.hideHUD()
    }
    
    func resetPwdSucceeded() {
        let storyboard: UIStoryboard = UIStoryboard(name: "Login", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: String(describing: SignInPopUpViewController.self)) as! SignInPopUpViewController
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        vc.delegate = self
        present(vc, animated: true)
    }
}

extension FirstLoginViewController: FirstLoginPopUpDelegate{
    
    func confirmation(confirmation: Bool) {
        if (confirmation == true){
            presenter?.showloginView()
        }
    }
}

extension FirstLoginViewController: UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch textField.tag {
        case 105 :
            let isValidPwd = textField.text?.isValidPassword() ?? false
            hasValidPassword = isValidPwd
            errorPwd.isHidden = isValidPwd
            isValidPwd ? textField.setTextField() : textField.setErrorTextField()
        case 106 :
            let isValidConfirmPwd = textField.text?.isValidPassword() ?? false
            hasValidConfirmPwd = isValidConfirmPwd
            errorConfirmPwd.isHidden = isValidConfirmPwd
            isValidConfirmPwd ? textField.setTextField() : textField.setErrorTextField()
        default:
            print("error")
        }
    }
}
