//
//  ListeOthersPresenter.swift
//  Synapse
//
//  Created by macbook on 19/7/2022.
//

import Foundation

class ListeOthersPresenter: ViewToPresenterListeOthersProtocol {
    var items: [Recepiant]?
    
    var numberOfItems: Int {
        items?.count ?? 0
    }
    
    func item(at index: Int) -> Recepiant? {
        items?[index]
    }
}
