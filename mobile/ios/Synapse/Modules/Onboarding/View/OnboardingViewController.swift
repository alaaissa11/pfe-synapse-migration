//
//  OnboardingViewController.swift
//  Synapse
//
//  Created by macbook on 7/9/2022.
//

import UIKit


class OnboardingViewController: UIViewController {
    

    var page: Int = 1
  
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var progressView3: UIProgressView!
    @IBOutlet weak var progressView2: UIProgressView!
    @IBOutlet weak var progressView1: UIProgressView!
    @IBOutlet weak var skipBtn: UIButton!
    @IBOutlet weak var nextBtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupCollectionView()

    }
    
    func setupUI(){
        nextBtn.roundCorners(.allCorners, radius: 8)
        nextBtn.setTitle(StringsLinker.OnboardingView.nextBtn, for: .normal)
        skipBtn.setTitle(StringsLinker.OnboardingView.SkipBtn, for: .normal)
    }
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "OnboardingCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "OnboardingCollectionViewCell")
        collectionView.register(UINib(nibName: "OnboardingPage2CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "OnboardingPage2CollectionViewCell")
        collectionView.register(UINib(nibName: "OnboardingPage3CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "OnboardingPage3CollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
    @IBAction func nextAction(_ sender: Any) {
        page = page + 1
        if page == 2{
        progressView2.progress = 1
        collectionView.scrollToItem(at: IndexPath(item: 1, section: 0),
                                           at: .centeredHorizontally, animated: true)
        }else if page == 3{
            nextBtn.setTitle(StringsLinker.OnboardingView.StartedBtn, for: .normal)
            progressView3.progress = 1
            collectionView.scrollToItem(at: IndexPath(item: 2, section: 0),
                                               at: .centeredHorizontally, animated: true)
        }else{
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let sceneDelegate = windowScene.delegate as? SceneDelegate
            else {
                return
            }
            let loginView = LoginRouter.createLoginModule()
            sceneDelegate.window?.rootViewController = loginView
        }
        
    }
    
    @IBAction func skipAction(_ sender: Any) {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let sceneDelegate = windowScene.delegate as? SceneDelegate
        else {
            return
        }
        let loginView = LoginRouter.createLoginModule()
        sceneDelegate.window?.rootViewController = loginView
    }
    
}

extension OnboardingViewController: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
           return 3
       }
       
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
           switch indexPath.row {
       case 0 :
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OnboardingCollectionViewCell", for: indexPath) as! OnboardingCollectionViewCell
               return cell
       case 1 :
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OnboardingPage2CollectionViewCell", for: indexPath) as! OnboardingPage2CollectionViewCell
               return cell
       default :
           let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OnboardingPage3CollectionViewCell", for: indexPath) as! OnboardingPage3CollectionViewCell
               return cell
       }
       }
       
    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width

        return CGSize(width:width , height: 700)
    }
       

   }

