//
//  ListOthersViewController.swift
//  Synapse
//
//  Created by macbook on 19/7/2022.
//

import UIKit

class ListOthersViewController: UIViewController {
    
    var presenter: ViewToPresenterListeOthersProtocol?
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var dismissView: UIView!
    @IBOutlet weak var cardView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupUI(){
        let gesture = UITapGestureRecognizer(target: self, action: #selector(self.closeViewController))
        dismissView.addGestureRecognizer(gesture)
        cardView.roundCorners([.topRight , .topLeft], radius: 8)
    }
    
    @objc func closeViewController() {
        dismiss(animated: true, completion: nil)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.othersTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.othersTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
    }
}

extension ListOthersViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.othersTableViewCell, for: indexPath) as! OthersTableViewCell
        cell.recepiant = presenter?.item(at: indexPath.row)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 110
    }
}
