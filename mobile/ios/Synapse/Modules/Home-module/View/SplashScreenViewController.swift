//
//  SplashScreenViewController.swift
//  Synapse
//
//  Created by macbook on 18/7/2022.
//

import UIKit
import AVFoundation
import AVKit

class SplashScreenViewController: UIViewController {
    
    var player: AVPlayer!
    var playerViewController: AVPlayerViewController!
    override func viewDidLoad() {
        super.viewDidLoad()
        let path = Bundle.main.path(forResource: "splash screen", ofType: "mp4")
        let url = NSURL(fileURLWithPath: path!) as! URL
        self.player = AVPlayer(url: url)
        self.playerViewController = AVPlayerViewController()
        //        playerViewController.delegate = self
        playerViewController.player = self.player
        playerViewController.showsPlaybackControls = false
        playerViewController.view.frame = self.view.bounds
        playerViewController.player?.pause()
        self.view.addSubview(playerViewController.view)
        NotificationCenter.default.addObserver(self, selector: #selector(playerDidFinishPlaying), name: NSNotification.Name.AVPlayerItemDidPlayToEndTime, object: self.player?.currentItem)
        player.play()
        // Do any additional setup after loading the view.
    }
    @objc func playerDidFinishPlaying() {
        
        
        
        let launchedBefore = UserDefaults.standard.bool(forKey: "hasLaunched")
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = windowScene.delegate as? SceneDelegate
        else {
            return
        }
        
        if launchedBefore {
            if (SessionManager.shared.connectedUser) != nil {
                
                sceneDelegate.window?.rootViewController = UINavigationController(rootViewController: TabBarController())
            }else {
                let loginView = LoginRouter.createLoginModule()
                sceneDelegate.window?.rootViewController = loginView
            }
        }else {
            let storyBoard: UIStoryboard = UIStoryboard(name: "Onboarding", bundle: nil)
            sceneDelegate.window?.rootViewController = storyBoard.instantiateInitialViewController()
            sceneDelegate.window?.makeKeyAndVisible()
            UserDefaults.standard.set(true, forKey: "hasLaunched")

        }
    }
}
