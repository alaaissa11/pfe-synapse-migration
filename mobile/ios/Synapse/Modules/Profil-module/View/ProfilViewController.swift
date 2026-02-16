//
//  ProfilViewController.swift
//  Synapse
//
//  Created by macbook on 16/5/2022.
//

import UIKit

class ProfilViewController: UIViewController  {
    
    // MARK: - Internal properties -
    
    var presenter: ViewToPresenterProfilProtocol?
    var user: User?
    
    
    
    @IBOutlet weak var UserBioLabel: UILabel!
    @IBOutlet weak var userEmailLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var ProfilImageView: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        presenter?.viewDidLoad()
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.ProfilView.profilTitle)
        let btn1 = UIButton(type: .custom)
        btn1.setImage(UIImage(named: "EditProfil"), for: .normal)
        btn1.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        btn1.addTarget(self, action: #selector(editButtonClicked), for: .touchUpInside)
        let item1 = UIBarButtonItem(customView: btn1)
        self.navigationItem.setRightBarButton(item1, animated: true)
        setupTableView()
        setupUI()

    }
    func setupUI(){
        user = SessionManager.shared.connectedUser
        ProfilImageView.roundCorners(.allCorners, radius: 10)
        ProfilImageView.layer.borderWidth = 3
        ProfilImageView.layer.borderColor = UIColor(red:255/255, green:225/255, blue:106/255, alpha: 1).cgColor
        if user?.photoProfile != ""{
        ProfilImageView.imageFromUrl(urlString: user?.photoProfile ?? "")
        }else {
        ProfilImageView.image = UIImage(named: "defaultUser")
        }
        userNameLabel.text = "\(user?.prenom ?? "") \(user?.nom ?? "")"
        userEmailLabel.text = user?.function?.description ?? ""
        UserBioLabel.text = user?.bio ?? ""
    }

    func setupTableView(){
        tableView.register(UINib(nibName: "BadgeTableViewCell", bundle: nil), forCellReuseIdentifier: "BadgeTableViewCell")
        tableView.register(UINib(nibName: "PointsTableViewCell", bundle: nil), forCellReuseIdentifier: "PointsTableViewCell")
        tableView.register(UINib(nibName: "RedeemPointsTableViewCell", bundle: nil), forCellReuseIdentifier: "RedeemPointsTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
        
    }
    @objc func editButtonClicked(sender: UIBarButtonItem) {
        presenter?.showEditProfilView()
    }
    @IBAction func seeGiftAction(_ sender: Any) {
        presenter?.showGiftShopView()
    }
    
}


extension ProfilViewController: UITableViewDelegate, UITableViewDataSource {
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.row {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: "BadgeTableViewCell", for: indexPath) as! BadgeTableViewCell
          
            cell.badge = presenter?.getAllItems() ?? []
            
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "PointsTableViewCell", for: indexPath) as! PointsTableViewCell
            cell.pointToGiveLabel.text = "\(SessionManager.shared.connectedUserPoint?.giftedPointsSum ?? 0)"
            cell.pointToSpendLabel.text = "\(SessionManager.shared.connectedUserPoint?.collectedPointsSum ?? 0)"
            
            return cell
        default :
            let cell = tableView.dequeueReusableCell(withIdentifier: "RedeemPointsTableViewCell", for: indexPath) as! RedeemPointsTableViewCell
            cell.giftShopBtn.addTarget(self, action: #selector(seeGiftAction(_:)), for: .touchUpInside)
            return cell
            
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.row {
        case 0 :if (presenter?.numberOfItems == 0) {return 0} else {return UITableView.automaticDimension}
       
        default:
            return UITableView.automaticDimension

        }
    }
}

extension ProfilViewController: PresenterToViewProfilProtocol {
    func reloadData() {
        tableView.reloadData()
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
