//
//  MoreViewController.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

protocol LogoutPopUpDelegate{
    func confirmation(confirmation: Bool)
}

class MoreViewController: UIViewController {
    
    var presenter: ViewToPresenterMoreProtocol?
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var logoutBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        logoutBtn.setTitle(StringsLinker.MoreView.logout, for: .normal)
        logoutBtn.roundCorners(.allCorners, radius: 8)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        titleLabel.text = StringsLinker.TabBarView.tabMore
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.moreTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.moreTableViewCell)
        
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    
    @IBAction func logoutAction(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "More", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: "LogoutPopUpViewController") as! LogoutPopUpViewController
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        vc.delegate = self
        present(vc, animated: true)
    }
    
    @objc func seeMoreAction(_ sender: UIButton) {
        switch sender.tag {
        case 200:
            presenter?.showGoalsManagerView()
        case 201:
            presenter?.showGiftShopView()
        default:
            presenter?.showSettingsView()
        }
    }
}


extension MoreViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.moreTableViewCell, for: indexPath) as! MoreTableViewCell
        
        switch indexPath.row {
        case 0 :
            cell.titleLabel.text = StringsLinker.MoreView.devPers
            cell.moreImage.image = Images.goal
            cell.btn.tag = 200
            break
        case 1 :
            cell.titleLabel.text = StringsLinker.MoreView.giftShop
            cell.moreImage.image = Images.gift
            cell.btn.tag = 201
            break
        default :
            cell.titleLabel.text = StringsLinker.MoreView.settings
            cell.moreImage.image = Images.settings
            cell.btn.tag = 202
            break
        }
        cell.btn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.row {
        case 0:
            if (SessionManager.shared.connectedUser?.function?.responsabilityLevel == 2){
                presenter?.showGoalsView()
            }else{
                presenter?.showGoalsManagerView()
            }
        case 1:
            presenter?.showGiftShopView()
        default:
            presenter?.showSettingsView()
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension MoreViewController: PresenterToViewMoreProtocol {
    
}

extension MoreViewController: LogoutPopUpDelegate{
    
    func confirmation(confirmation: Bool) {
        if (confirmation == true){
            SessionManager.shared.logout()
            presenter?.showloginView()
        }
    }
}
