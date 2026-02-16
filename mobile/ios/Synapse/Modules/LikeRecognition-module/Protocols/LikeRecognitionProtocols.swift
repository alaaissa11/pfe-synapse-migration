//
//  LikeRecognitionProtocols.swift
//  Synapse
//
//  Created by macbook on 25/7/2022.
//

import UIKit

protocol ViewToPresenterLikeRecognitionProtocol: AnyObject {
    var items : [Recepiant]? { get set }
    var numberOfItems : Int {get}
    func item(at index: Int) -> Recepiant?
}

protocol PresenterToRouterLikeRecognitionProtocol: AnyObject {
    static func createLikeRecognitionModule(with items: [Recepiant]) -> UIViewController
}

