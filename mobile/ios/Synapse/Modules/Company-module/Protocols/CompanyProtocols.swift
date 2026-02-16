//
//  CompanyProtocols.swift
//  Synapse
//
//  Created by macbook on 28/7/2022.
//

import UIKit

protocol ViewToPresenterCompanyProtocol: AnyObject {
    var router: PresenterToRouterCompanyProtocol? { get set }
    var items : [Company]? { get set }
    var numberOfItems : Int {get}
    func item(at index: Int) -> Company?
}
protocol PresenterToRouterCompanyProtocol: AnyObject {
    static func createCompanyModule(with items: [Company]) -> UIViewController
}

