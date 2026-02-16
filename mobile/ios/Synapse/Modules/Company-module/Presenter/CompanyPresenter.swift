//
//  CompanyPresenter.swift
//  Synapse
//
//  Created by macbook on 28/7/2022.
//

import Foundation

class CompanyPresenter : ViewToPresenterCompanyProtocol{
    var router: PresenterToRouterCompanyProtocol?
    
    var items: [Company]?
    
    var numberOfItems: Int {
        items?.count ?? 0
    }
    func item(at index: Int) -> Company? {
        items?[index]
    }
}
