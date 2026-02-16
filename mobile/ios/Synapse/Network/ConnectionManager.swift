//
//  ConnectionManager.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 25/2/2022.
//

import Foundation
import Alamofire
import UIKit
import SwiftMessages

enum Environnement {
    case developement
    case qualif
    case staging
    case production
}

class ConnectionManager {
    
    private var currentViewController : UIViewController? = nil
    
    //shared instance
    static let shared = ConnectionManager()
    static let environnement : Environnement = .developement
    let reachabilityManager = NetworkReachabilityManager()
    
    class func APIBasePath() -> String {
        switch environnement {
        case .developement:
            return (SessionManager.shared.selectedCompany?.urlBackend ?? "")
        case .qualif:
            return "https://synapse-api.dev2.addinn-group.com/"
        case .staging:
            return "https://synapse-api.staging.addinn.com/"
        case .production:
            return "https://synapse-api.dev2.addinn-group.com/"
        }
    }
    
    class func APIBaseSpatPath() -> String {
        switch environnement {
        case .developement:
            return "https://spat-api.dev2.addinn-group.com/"
        case .qualif:
            return "https://synapse-api.dev2.addinn-group.com/"
        case .staging:
            return "https://synapse-api.staging.addinn.com/"
        case .production:
            return "https://synapse-api.dev2.addinn-group.com/"
        }
    }

    
    public func currentViewController(_ vc: UIViewController?) {
        currentViewController = vc
        SwiftMessages.hide()
        self.startNetworkReachabilityObserver() // Start network observer
    }
    
    public func deinitViewController() {
        self.currentViewController = nil
        SwiftMessages.hide()
    }
    
    public func stopNetworkReachabilityObserver() {
        reachabilityManager?.stopListening()
    }
    
    public func startNetworkReachabilityObserver() {
        
        self.reachabilityManager?.startListening(onUpdatePerforming: {networkStatusListener in
                        
            switch networkStatusListener {
            case .notReachable:
                print("The network is not reachable.")
            case .reachable(.ethernetOrWiFi):
                SwiftMessages.hide()
            case .reachable(.cellular):
                SwiftMessages.hide()
            case .unknown :
                break
                
            }
            
        })
    }
    
    public func isUserConnected() -> Bool {
        var isConnected = false
        self.reachabilityManager?.startListening(onUpdatePerforming: {networkStatusListener in
                        
            switch networkStatusListener {
            case .notReachable:
                isConnected = false
                print("The network is not reachable.")
//                self.currentViewController?.showTopToast(withMessage: "The network is not reachable.", withIcon: false)
            case .reachable(.ethernetOrWiFi):
                
                SwiftMessages.hide()
                isConnected = true
            case .reachable(.cellular):
                SwiftMessages.hide()
                isConnected = true
            case .unknown :
                isConnected = false
                break
                
            }
            
        })
        return isConnected
    }
}

struct Connectivity {
  static let sharedInstance = NetworkReachabilityManager()!
  static var isConnectedToInternet:Bool {
      return self.sharedInstance.isReachable
    }
}
