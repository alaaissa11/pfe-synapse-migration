//
//  ListeOthersProtocols.swift
//  Synapse
//
//  Created by macbook on 19/7/2022.
//

import UIKit

protocol ViewToPresenterListeOthersProtocol: AnyObject {
    var items : [Recepiant]? { get set }
    var numberOfItems : Int {get}
    func item(at index: Int) -> Recepiant?
}
