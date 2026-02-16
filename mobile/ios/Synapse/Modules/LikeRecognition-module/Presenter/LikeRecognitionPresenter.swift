//
//  LikeRecognitionPresenter.swift
//  Synapse
//
//  Created by macbook on 25/7/2022.
//

import Foundation

class LikeRecognitionPresenter: ViewToPresenterLikeRecognitionProtocol {
    
    var items: [Recepiant]?
    
    var numberOfItems: Int {
        items?.count ?? 0
    }
    
    func item(at index: Int) -> Recepiant? {
        items?[index]
    }
}
