//
//  GiftShopViewController.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit

protocol GiftShopDelegate{
    func didSelect(giftID: String)
}
protocol GiftPopUpDelegate{
    func confirmation(confirmation: Bool)
}

class GiftShopViewController: UIViewController {
    
    var presenter: ViewToPresenterGiftShopProtocol?
    var giftId: String = ""
    
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.GiftshopView.giftshopTitle)
        presenter?.viewDidload()
        tableView.reloadData()

    }
    func setupTableView(){
        tableView.register(UINib(nibName: "GiftShopTableViewCell", bundle: nil), forCellReuseIdentifier: "GiftShopTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
    }
}

extension GiftShopViewController: UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "GiftShopTableViewCell", for: indexPath) as! GiftShopTableViewCell
        cell.gift = presenter?.item(at: indexPath.row)
        cell.delegate = self
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
        
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension GiftShopViewController: PresenterToViewGiftShopProtocol {
    func getGiftSucceeded() {
        presenter?.viewDidloadPoint()
        tableView.reloadData()
    }
    
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }
    
    func reloadData() {
        tableView.reloadData()
    }
    
    func showError() {
        self.hideHUD()
    }
}


extension GiftShopViewController: GiftShopDelegate{
    func didSelect(giftID: String) {
        giftId = giftID
        let storyboard: UIStoryboard = UIStoryboard(name: "GiftShop", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: "GiftShopPopupViewController") as! GiftShopPopupViewController
        vc.delegate = self
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
    }
}

extension GiftShopViewController: GiftPopUpDelegate{
    func confirmation(confirmation: Bool) {
        if (confirmation == true){
            presenter?.DemandeGiftAPI(giftId)
        }
    }
    
}
