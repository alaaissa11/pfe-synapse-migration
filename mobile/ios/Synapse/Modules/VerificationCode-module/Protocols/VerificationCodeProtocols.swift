import Foundation
import UIKit

protocol ViewToPresenterVerificationCodeProtocol: AnyObject {
    var view: PresenterToViewVerificationCodeProtocol? { get set }
    var router: PresenterToRouterVerificationCodeProtocol? { get set }
    var code : ResetPassword? { get set }
    func getCode() -> ResetPassword?
    func showloginView()
    func showResetPwdView(with code: ResetPassword)

}

protocol PresenterToViewVerificationCodeProtocol: AnyObject {
 }

protocol PresenterToRouterVerificationCodeProtocol: AnyObject {
    static func createVerificationCodeModule(with code: ResetPassword) -> UIViewController
    func pushResetPwdScreen(from view: PresenterToViewVerificationCodeProtocol, with code: ResetPassword)
    func pushloginScreen(from view: PresenterToViewVerificationCodeProtocol)


}
