//
//  StringExtension.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 10/3/2022.
//

import Foundation

extension String {
    func toDate() -> Date{
        let dateFormatter = DateFormatter()
        let dateS = String(self.dropLast())
        let dateS1 = String(dateS.dropLast())
        let dateS2 = String(dateS1.dropLast())
        dateFormatter.dateFormat = "YYYY'-'MM'-'dd'T'HH':'mm':'ss'.'s"
        let date = dateFormatter.date(from: dateS2) ?? Date()
        return date
    }
    func toDate(with format: String) -> Date{
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        let date = dateFormatter.date(from: self) ?? Date()
        return date
    }
    func isValidEmail() -> (Bool) {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: self)
    }
    public func isValidPassword() -> (Bool) {
        let passwordRegex = "^(?=.*\\d)(?=.*[a-z])(?=.*[A-Z])[0-9a-zA-Z!@#$%^&*()\\-_=+{}|?>.<,:;~`’]{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: self)
    }
    
    var localized: String {
        let path = Bundle.main.path(forResource: LanguageHelper.language , ofType: "lproj")
        let bundle = Bundle(path: path!)
        return NSLocalizedString(self, tableName: nil, bundle: bundle!, value: "", comment: "")
    }
    
    func convertDate(withFormat: String?) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = withFormat
        let date =  dateFormatter.date(from: self)
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.dateTimeStyle = .named
        let relativeDate = formatter.localizedString(for: date ?? Date(), relativeTo: Date())
        return relativeDate
    }
}
