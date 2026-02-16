//
//  LikeRecognitionViewController.swift
//  Synapse
//
//  Created by macbook on 25/7/2022.
//

import UIKit

class LikeRecognitionViewController: UIViewController {
    
    var presenter: ViewToPresenterLikeRecognitionProtocol?
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var likeLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupUI(){
        if (presenter?.numberOfItems ?? 0) > 1 {
            likeLabel.text = String(presenter?.numberOfItems ?? 0) + " " + StringsLinker.RecognitionView.recognitionLikes
        }else {
            likeLabel.text = String(presenter?.numberOfItems ?? 0) + " " + StringsLinker.RecognitionView.recognitionLike
        }
        tableView.roundCorners([.topLeft, .topRight], radius: 20)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.likeRecognitionTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.likeRecognitionTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
    }
}

extension LikeRecognitionViewController: UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.likeRecognitionTableViewCell, for: indexPath) as! LikeRecognitionTableViewCell
        cell.users = presenter?.item(at: indexPath.row)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}
