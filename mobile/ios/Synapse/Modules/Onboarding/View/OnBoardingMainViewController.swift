//
//  OnBoardingMainViewController.swift
//  Synapse
//
//  Created by Mohamed Sadok  Krichen on 16/9/2022.
//

import UIKit
import CHIPageControl

class OnBoardingMainViewController: UIViewController {

    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var nextBtn: UIButton!
    @IBOutlet weak var skipBtn: UIButton!
    @IBOutlet weak var pageControl: CHIPageControlJaloro!
    
    weak var onBoardingPageViewController: OnboardingPageViewController?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    func setupUI(){
        nextBtn.roundCorners(.allCorners, radius: 8)
        nextBtn.setTitle(StringsLinker.OnboardingView.nextBtn, for: .normal)
        skipBtn.setTitle(StringsLinker.OnboardingView.SkipBtn, for: .normal)
        
        pageControl.numberOfPages = 3
        pageControl.radius = 4
        pageControl.elementWidth = 110
        pageControl.elementHeight = 2
        pageControl.tintColor = .lightGray
        pageControl.currentPageTintColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1)
        pageControl.padding = 6
    }
    @IBAction func nextBtnAction(_ sender: Any) {
        if pageControl.currentPage + 1 > 2 {
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let sceneDelegate = windowScene.delegate as? SceneDelegate
            else {
                return
            }
            let loginView = LoginRouter.createLoginModule()
            sceneDelegate.window?.rootViewController = loginView
        } else {
            onBoardingPageViewController?.turnPage(to: pageControl.currentPage + 1)
        }
        
    }
    @IBAction func skipBtnAction(_ sender: Any) {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = windowScene.delegate as? SceneDelegate
        else {
            return
        }
        let loginView = LoginRouter.createLoginModule()
        sceneDelegate.window?.rootViewController = loginView
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let onBoardingViewController = segue.destination as? OnboardingPageViewController {
            onBoardingViewController.pageViewControllerDelagate = self
            onBoardingPageViewController = onBoardingViewController
        }
    }

}

extension OnBoardingMainViewController: onboardingPageViewControllerDelegate {

    func setupPageController(numberOfPage: Int) {
        pageControl.numberOfPages = numberOfPage
    }

    func turnPageController(to index: Int) {
        pageControl.set(progress: index, animated: true)
    }
}
