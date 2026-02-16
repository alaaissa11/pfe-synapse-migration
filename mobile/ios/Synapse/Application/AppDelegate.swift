//
//  AppDelegate.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 19/4/2022.
//

import UIKit
import IQKeyboardManager
import FirebaseCore
import FirebaseMessaging
import Alamofire
@main
class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        FirebaseApp.configure()
        IQKeyboardManager.shared().isEnabled = true
        IQKeyboardManager.shared().toolbarTintColor = .appGreen
        UNUserNotificationCenter.current().delegate = self
        Messaging.messaging().delegate = self
        
        // SETUP NOTIFICATION RECEPTION
        UNUserNotificationCenter.current().delegate = self
        let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
        UNUserNotificationCenter.current().requestAuthorization(
          options: authOptions) { _, _ in }
        
        application.registerForRemoteNotifications()
        setUpUINavigationBar()
//        saveLastVisitDate()
        resetUserData()
        statutUser()
        return true
    }
    
    
    
    func setUpUINavigationBar() {
        // set back button icon image
        
        let barButtonApperance = UIBarButtonItem.appearance()
        let attributes = [NSAttributedString.Key.font:  UIFont(name: "Helvetica-Bold", size: 0.1)!, NSAttributedString.Key.foregroundColor: UIColor.clear]
        barButtonApperance.setTitleTextAttributes(attributes, for: .normal)
        barButtonApperance.setTitleTextAttributes(attributes, for: .highlighted)
        barButtonApperance.setTitleTextAttributes(attributes, for: .selected)
        barButtonApperance.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .normal)
        barButtonApperance.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .highlighted)
        barButtonApperance.setTitleTextAttributes([NSAttributedString.Key.foregroundColor: UIColor.clear], for: .selected)
        barButtonApperance.setBackButtonTitlePositionAdjustment(UIOffset(horizontal: 0, vertical: 0), for:UIBarMetrics.default)
        
        let navigationBarAppearence = UINavigationBar.appearance()

        navigationBarAppearence.tintColor = .white
        navigationBarAppearence.isTranslucent = true
        navigationBarAppearence.setBackgroundImage(UIImage(), for: .default)
        navigationBarAppearence.shadowImage = UIImage()
        navigationBarAppearence.backIndicatorImage = UIImage(named: "Icon material-arrow_back")?.withRenderingMode(.alwaysOriginal)
        navigationBarAppearence.backIndicatorTransitionMaskImage = UIImage(named: "Icon material-arrow_back")?.withRenderingMode(.alwaysOriginal)
        navigationBarAppearence.backItem?.backBarButtonItem?.imageInsets = UIEdgeInsets(top: -40, left: 0, bottom: 0, right: 0)
        navigationBarAppearence.setNavigationBarBorderColor(.clear)

        
    }
    
    func resetUserData() {
        
        if let userID = SessionManager.shared.connectedUser?.userID {
            let parameters : Parameters = [
                "UserId" : userID
            ]
            AF.request(ConnectionManager.APIBasePath() + APIURL.getUserByID, method: .get, parameters: parameters, encoding: URLEncoding(destination: .queryString)).responseJSON {response in
                if response.response?.statusCode == 200 {
                    if let data = response.data {
                        if let user = try? JSONDecoder().decode(User.self, from: data) {
                            SessionManager.shared.saveConnectedUser(user: user)
                        }
                    } else {
                        
                    }
                } else {
                    
                }
            }.cURLDescription { curl in
                print(curl)
            }
        }
    }
    
    func saveLastVisitDate() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let date = Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
        let today = dateFormatter.date(from: date.toString(dateFormat: "yyyy-MM-dd")) ?? Date()
        print(today)
        if let lastDate = UserDefaults.standard.object(forKey: "LastDate") as? Date {
            print(lastDate)
            if lastDate < today {
                UserDefaults.standard.set(today, forKey: "LastDate")
                reseatGivebalePointApi()
            }
        } else {
            UserDefaults.standard.set(today, forKey: "LastDate")
            reseatGivebalePointApi()
        }
    }
    
    func statutUser() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
        let today = dateFormatter.date(from: Date().toString(dateFormat: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")) ?? Date()
        if let endMute = SessionManager.shared.notificationOff?.endMute?.toDate(){
            if endMute < today {
            var notifcation = Settings(endMute: "", startMute: "", isOn: true, nbrHour: 0)
            SessionManager.shared.saveNotificationOff(notif: notifcation)
            }
        }
      
    }
    
    func reseatGivebalePointApi(){
        var headers = HTTPHeaders()
        headers = ["userId" : (SessionManager.shared.connectedUser?.userID ?? "")]
     
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.reseatGivebalePoint, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers).responseJSON {response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let reseatPoints = try? JSONDecoder().decode(Bool.self, from: data) {
                    } else {
                    }
                } else {
                }
            } else {
                
            }
        }.cURLDescription { curl in
            print(curl)
        }
        

    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

extension AppDelegate: UNUserNotificationCenterDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        if #available(iOS 14.0, *) {
            completionHandler([.banner, .sound])
        } else {
            completionHandler([.sound, .alert])
        }
    }
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        completionHandler()
    }
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
    }
    
}

extension AppDelegate: MessagingDelegate {
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        let tokenDict = ["token": fcmToken ?? ""]
            NotificationCenter.default.post(
                name: NSNotification.Name(rawValue: "FCMToken"),
              object: nil,
              userInfo: tokenDict)
//        sendFCMToken(token: fcmToken ?? "")
    }
    
//    func sendFCMToken(token: String) {
//        let parameters : Parameters = [
//            "userId" : SessionManager.shared.connectedUser?.userID ?? "",
//            "token" : token
//        ]
//
//        AF.request(ConnectionManager.APIBasePath() + APIURL.addFCMToken, method: .post, parameters: parameters, encoding: JSONEncoding.default).responseJSON {response in
//            if response.response?.statusCode == 200 {
//                print("token send successfully")
//            } else {
//
//            }
//        }.cURLDescription { curl in
//            print(curl)
//        }
//    }
    
}
