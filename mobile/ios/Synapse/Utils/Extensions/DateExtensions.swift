//
//  DateExtensions.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 18/2/2022.
//

import Foundation


extension Date {
    func toString( dateFormat format  : String, utc : Bool = false) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        if utc {
            dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
        }
        
        return dateFormatter.string(from: self)
    }
    
 
    var startOfMonth: Date {
        
        let calendar = Calendar(identifier: .gregorian)
        let components = calendar.dateComponents([.year, .month], from: self)
        
        return  calendar.date(from: components)!
    }
    
    var endOfMonth: Date {
        var components = DateComponents()
        components.month = 1
        components.second = -1
        return Calendar(identifier: .gregorian).date(byAdding: components, to: startOfMonth)!
    }
    var month: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMMM"
        return dateFormatter.string(from: self)
    }
}
