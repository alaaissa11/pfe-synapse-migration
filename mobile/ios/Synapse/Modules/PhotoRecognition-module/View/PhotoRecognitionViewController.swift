//
//  PhotoRecognitionViewController.swift
//  Synapse
//
//  Created by macbook on 9/8/2022.
//

import UIKit

class PhotoRecognitionViewController: UIViewController {
    
    var presenter: ViewToPresenterPhotoRecognitionProtocol?
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var titleLabel: UILabel!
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
        let nbItems = presenter?.numberOfItems ?? 0
        titleLabel.text = nbItems > 1 ? String(nbItems) + " Photos" : String(nbItems) + " Photo"
        
        tableView.roundCorners([.topLeft, .topRight], radius: 20)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.photoTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.photoTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
    }
}

extension PhotoRecognitionViewController: UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.photoTableViewCell, for: indexPath) as! PhotoTableViewCell
        cell.photos = presenter?.item(at: indexPath.row)
        return cell
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
        
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
        
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}
