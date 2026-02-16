//
//  NotificationPresenter.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//


import Foundation


class NotificationPresenter: ViewToPresenterNotificationProtocol {
    
    var router: PresenterToRouterNotificationProtocol?
    
    var itemsNotif: [Notification]?
    var numberOfItems: Int {
        itemsNotif?.count ?? 0
    }
    func item(at index: Int) -> Notification? {
        itemsNotif?[index]
    }
}
