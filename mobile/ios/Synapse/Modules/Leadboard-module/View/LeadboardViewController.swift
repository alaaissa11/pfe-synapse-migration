//
//  LeadboardViewController.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

class LeadboardViewController: UIViewController {
    
    var presenter: ViewToPresenterLeadboardProtocol?
    
 
    
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        let date = Date()
        let calendarDate = Calendar.current.dateComponents([.day, .year, .month], from: date)
        presenter?.getTopAppreciatedListAPI(calendarDate.month ?? 0, year: calendarDate.year ?? 0)
        presenter?.getTopGenerousListAPI(calendarDate.month ?? 0, year: calendarDate.year ?? 0)

       
    }
    
        func setupTableView(){
            
        tableView.register(UINib(nibName: "LeadboardSectionTableViewCell", bundle: nil), forCellReuseIdentifier: "LeadboardSectionTableViewCell")
        tableView.register(UINib(nibName: "LeadboardTableViewCell", bundle: nil), forCellReuseIdentifier: "LeadboardTableViewCell")
        tableView.register(UINib(nibName: "Top3TableViewCell", bundle: nil), forCellReuseIdentifier: "Top3TableViewCell")
            tableView.register(UINib(nibName: "Top3AppreciatedTableViewCell", bundle: nil), forCellReuseIdentifier: "Top3AppreciatedTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
        
    }
    
    @objc func seeMoreAction(_ sender: UIButton) {
        if (sender.tag == 500) {
            presenter?.showTopAppreciatedlView()
        }
        else if (sender.tag == 501) {
            presenter?.showTopGenerouslView()
        }
       
    }
    
 

}


extension LeadboardViewController: UITableViewDelegate , UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
       return 2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (section == 0){
            if presenter?.numberOfItemsTopAppreciated ?? 0 > 5{
                return 3
            } else if presenter?.numberOfItemsTopAppreciated == 4{
                return 2
            } else if presenter?.numberOfItemsTopAppreciated == 0   {
                return 0
            } else {
                return 1
            }
        }
        else {
            if presenter?.numberOfItems ?? 0 > 5{
                return 3
            } else if presenter?.numberOfItems == 4{
                return 2
            } else if presenter?.numberOfItems == 0   {
                return 0
            } else {
                return 1
            }
        }
      }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
            
        case 0:
            switch indexPath.row {
            case 0:
                let cell = tableView.dequeueReusableCell(withIdentifier: "Top3AppreciatedTableViewCell", for: indexPath) as! Top3AppreciatedTableViewCell
                cell.topAppreciated = presenter?.getAllItemsTopAppreciated() ?? []

                return cell
            case 1:
                let cell = tableView.dequeueReusableCell(withIdentifier: "LeadboardTableViewCell", for: indexPath) as! LeadboardTableViewCell
                cell.range.text = "4"
                cell.topAppreciated = presenter?.itemTopAppreciated(at: 3)

                return cell
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: "LeadboardTableViewCell", for: indexPath) as! LeadboardTableViewCell
                cell.range.text = "5"
                cell.topAppreciated = presenter?.itemTopAppreciated(at: 4)

                return cell
            }
       
 
        default :
            switch indexPath.row {
            case 0:
                let cell = tableView.dequeueReusableCell(withIdentifier: "Top3TableViewCell", for: indexPath) as! Top3TableViewCell
                cell.topGenerous = presenter?.getAllItems() ?? []
                return cell
            case 1:
                let cell = tableView.dequeueReusableCell(withIdentifier: "LeadboardTableViewCell", for: indexPath) as! LeadboardTableViewCell
                cell.range.text = "4"
                cell.topGenerous = presenter?.item(at: 3)
                return cell

            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: "LeadboardTableViewCell", for: indexPath) as! LeadboardTableViewCell
                cell.range.text = "5"
                cell.topGenerous = presenter?.item(at: 4)

                return cell
            }
            }
    
          
        
        
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if (section == 0){
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: LeadboardSectionTableViewCell.self)) as! LeadboardSectionTableViewCell
            cell.label.text = StringsLinker.LeaderBoardView.appreciated
            cell.seeAllBtn.tag = 500
            cell.seeAllBtn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
            cell.seeAllBtn.setTitle(StringsLinker.GeneralButton.seeAllButton, for: .normal)
            return cell
        }
        if (section == 1) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: LeadboardSectionTableViewCell.self)) as! LeadboardSectionTableViewCell
            cell.label.text = StringsLinker.LeaderBoardView.generous
            cell.seeAllBtn.tag = 501
            cell.seeAllBtn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
            cell.seeAllBtn.setTitle(StringsLinker.GeneralButton.seeAllButton, for: .normal)

            return cell
        }
      
           return nil
        }
        
  
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 41
        
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension LeadboardViewController: PresenterToViewLeadboardProtocol {
    func reloadData() {
        tableView.reloadData()
    }
    
    func showError() {
        self.showHud()
    }
    
    func showLoading() {
        self.showHud()
    }
    
    func hideLoading() {
        self.hideHUD()
    }

    
}
