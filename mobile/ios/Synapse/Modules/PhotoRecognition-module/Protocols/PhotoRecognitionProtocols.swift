//
//  PhotoRecognitionProtocols.swift
//  Synapse
//
//  Created by macbook on 9/8/2022.
//

import UIKit

protocol ViewToPresenterPhotoRecognitionProtocol: AnyObject {
    var items : [String]? { get set }
    var numberOfItems : Int {get}
    func item(at index: Int) -> String?
}

protocol PresenterToRouterPhotoRecognitionProtocol: AnyObject {
    static func createPhotoRecognitionModule(with items: [String]) -> UIViewController
}

