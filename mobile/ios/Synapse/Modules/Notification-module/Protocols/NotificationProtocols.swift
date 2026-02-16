//
//  NotificationProtocols.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

protocol ViewToPresenterNotificationProtocol: AnyObject {
    var router: PresenterToRouterNotificationProtocol? { get set }
    
    var itemsNotif : [Notification]? { get set }
    var numberOfItems : Int {get}
    func item(at index: Int) -> Notification?
}

protocol PresenterToRouterNotificationProtocol: AnyObject {
    static func createNotificationModule(with itemsNotif: [Notification]) -> UIViewController
}
