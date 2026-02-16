//
//  ProfilPopUpViewController.swift
//  Synapse
//
//  Created by macbook on 5/7/2022.
//

import UIKit

class ProfilPopUpViewController: UIViewController {
    
    var presenter: ViewToPresenterProfilRecognitionProtocol?


    @IBOutlet weak var profilLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var bioLabel: UILabel!
    @IBOutlet weak var functionLabel: UILabel!
    @IBOutlet weak var recognizeBtn: UIButton!
    @IBOutlet weak var backBtn: UIButton!
    @IBOutlet weak var avatarImageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupCollectionView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        presenter?.viewDidLoad(id: presenter?.collab?.userID ?? "")
    }
    func setupUI(){
        cardView.roundCorners(.allCorners, radius: 10)
        backBtn.roundCorners(.allCorners, radius: 4)
        backBtn.layer.borderWidth = 1
        backBtn.layer.borderColor = UIColor(red: 217.0 / 255.0, green: 217.0 / 255.0, blue: 217.0 / 255.0, alpha: 1).cgColor
        avatarImageView.roundCorners(.allCorners, radius: 10)
        avatarImageView.layer.borderWidth = 2
        avatarImageView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
        if presenter?.collab?.photoProfile != "" {
            avatarImageView.imageFromUrl(urlString: presenter?.collab?.photoProfile ?? "")
        }else{
            avatarImageView.image = UIImage(named: "defaultUser")
        }
        nameLabel.text = (presenter?.collab?.prenom ?? "") + " " + (presenter?.collab?.nom ?? "")
        functionLabel.text = presenter?.collab?.function?.description ?? ""
        bioLabel.text = presenter?.collab?.bio ?? ""
        profilLabel.text = StringsLinker.ProfilView.profilTitle
        backBtn.setTitle(StringsLinker.GeneralButton.backButton, for: .normal)

    }
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "BadgeCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BadgeCollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }

  
    @IBAction func backAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    

}


extension ProfilPopUpViewController: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {

    
 
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BadgeCollectionViewCell", for: indexPath) as! BadgeCollectionViewCell
        cell.badge = presenter?.item(at: indexPath.row)

        return cell
    
    }
    

    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 34, height: 34)
    }

    
    
    
}

extension ProfilPopUpViewController: PresenterToViewProfilRecognitionProtocol {
    func reloadData() {
        collectionView.reloadData()
    }
    func showError() {
        self.hideHUD()
    }
    func showLoading() {
        self.showHud()
    }
    func hideLoading() {
        self.hideHUD()
    }
    
}
