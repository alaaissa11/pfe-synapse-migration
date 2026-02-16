import Foundation

class VerificationCodePresenter : ViewToPresenterVerificationCodeProtocol {
       
    var view: PresenterToViewVerificationCodeProtocol?
        
    var router: PresenterToRouterVerificationCodeProtocol?
  
    var code : ResetPassword?

    func showResetPwdView(with code: ResetPassword) {
        router?.pushResetPwdScreen(from: view!, with: code)
    }
    func showloginView() {
        router?.pushloginScreen(from: view!)
    }
    func getCode() -> ResetPassword? {
        return code
    }
}
