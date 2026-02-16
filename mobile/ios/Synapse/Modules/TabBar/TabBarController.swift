//
//  TabBarController.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//

import UIKit

class TabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        UITabBar.appearance().barTintColor = .white
        tabBar.isTranslucent = false
        tabBar.tintColor = .deepGreen
        setupVCs()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    
    fileprivate func createNavController(for rootViewController: UIViewController,
                                         title: String,
                                         image: UIImage) -> UIViewController {
        let navController = UINavigationController(rootViewController: rootViewController)
        navController.tabBarItem.title = title
        navController.tabBarItem.image = image
        navController.navigationBar.prefersLargeTitles = true
        rootViewController.navigationItem.title = title
        return navController
    }
    
    func createViewController() -> UIViewController  {
        let homeVC = HomeRouter.createHomeModule()
        homeVC.tabBarItem.title = StringsLinker.TabBarView.tabHome
        homeVC.tabBarItem.image = UIImage(named: "home")!
        
        return homeVC
    }
    
    func createProfileViewController() -> UIViewController {
        let reconnaissanceVC = ReconnaissanceRouter.createReconnaissanceModule()
        reconnaissanceVC.tabBarItem.title = StringsLinker.TabBarView.tabRecognition
        reconnaissanceVC.tabBarItem.image = UIImage(named: "reconnaissance")!
        
        return reconnaissanceVC
    }
    
    func createLeaderBoardViewController() -> UIViewController {
        let leadboardVC = LeadboardRouter.createLeadboardModule()
        leadboardVC.tabBarItem.title = StringsLinker.TabBarView.tabLeaderBoard
        leadboardVC.tabBarItem.image = UIImage(named: "leaderboard")!
        
        return leadboardVC
    }
    
    func createMoreViewController() -> UIViewController {
        let moreVC = MoreRouter.createMoreModule()
        moreVC.tabBarItem.title = StringsLinker.TabBarView.tabMore
        moreVC.tabBarItem.image = UIImage(named: "more")!
        
        return moreVC
    }
    
    
    
    func setupVCs() {
        viewControllers = [ createViewController(), createProfileViewController(), createLeaderBoardViewController(), createMoreViewController()
//           createNavController(for: ViewController(), title: NSLocalizedString("Home", comment: ""), image: UIImage(named: "home")!),
//            createNavController(for: ViewController(), title: NSLocalizedString("Recognition", comment: ""), image: UIImage(named: "reconnaissance")!),
//            createNavController(for: ViewController(), title: NSLocalizedString("Leaderboard", comment: ""), image: UIImage(named: "leaderboard")!)
        ]
    }
    
    
}
