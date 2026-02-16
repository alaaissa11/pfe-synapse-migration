//
//  PhotoRecognitionPresenter.swift
//  Synapse
//
//  Created by macbook on 9/8/2022.
//

import Foundation

class PhotoRecognitionPresenter: ViewToPresenterPhotoRecognitionProtocol {
    
    var items: [String]?
    
    var numberOfItems: Int {
        items?.count ?? 0
    }
    
    func item(at index: Int) -> String? {
        items?[index]
    }
}
