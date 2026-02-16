//
//  NotificationViewController.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class NotificationViewController: UIViewController  {
    
    // MARK: - Internal properties -
    
    var presenter: ViewToPresenterNotificationProtocol?
    

    @IBOutlet weak var NoDataLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText("Notification")
        NotificationCenter.default.post(name: NSNotification.Name("Notification"), object: presenter?.itemsNotif)
    }

    func setupTableView(){
        if (presenter?.numberOfItems == 0){
            NoDataLabel.isHidden = false
            tableView.isHidden = true
        }else {
            NoDataLabel.isHidden = true
            tableView.isHidden = false
            tableView.register(UINib(nibName: Cells.challengeNotifTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.challengeNotifTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
        }
    }
}

extension NotificationViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
          let cell = tableView.dequeueReusableCell(withIdentifier: Cells.challengeNotifTableViewCell, for: indexPath) as! ChallengeNotifTableViewCell
             cell.notification = presenter?.item(at: indexPath.row)
            return cell
    }
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 106
    }
    
     func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

