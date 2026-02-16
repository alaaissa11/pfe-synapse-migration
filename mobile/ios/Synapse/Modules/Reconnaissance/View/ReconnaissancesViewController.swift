//
//  ReconnaissancesViewController.swift
//  Synapse
//
//  Created by Alaeddine Houas on 19/5/2022.
//

import UIKit
protocol ReconnaissancesDelegate{
    func didSelect(reconnnaisanceId: String)
}

class ReconnaissancesViewController: UIViewController {
    
    // MARK: - Internal properties -
    
    var presenter: ViewToPresenterReconnaissanceProtocol?
    var recepiant: String = ""

    
    // MARK: - Private properties -
    
    
    @IBOutlet weak var sousTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var backBtn: UIButton!
    
    var indexReconnaissance: Int = 0
    var isFromHome = false
    var idReconnnaisance: String = ""
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUIViews()
        backBtn.isHidden = isFromHome ? false : true
        titleLabel.text = StringsLinker.RecognitionView.recognitionTitle
        sousTitleLabel.text = StringsLinker.RecognitionView.recognitionSousTitle
        presenter?.addRecognitionViewDidload()
        NotificationCenter.default.addObserver(self, selector: #selector(updaterecognitionList(_:)), name: NSNotification.Name("goalUpdated"), object: nil)
    }
    override func viewWillAppear(_ animated: Bool) {
        presenter?.viewDidLoad()
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    @objc func updaterecognitionList(_ sender: NSNotification) {
        presenter?.viewDidLoad()
    }
    func setUpUIViews(){
        setUpTableView()
        plusButton.roundCorners(.allCorners, radius: 5)
    }
    
    func setUpTableView() {
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName: String(describing: ReconnaissanceTableViewCell.self), bundle: nil) ,forCellReuseIdentifier:  String(describing: ReconnaissanceTableViewCell.self))
    }
    
    
    @IBAction func addRecognitionAction(_ sender: Any) {
        presenter?.showAddRecognitionView(with: presenter?.getAllItemsUser() ?? [], isGoal: false)
    }
    @IBAction func backBtnAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func showCommentsAction(_ sender: Any) {
        presenter?.showCommentView(with: presenter?.item(at: indexReconnaissance).comments?.reversed() ?? [] ,idReconnaissance: idReconnnaisance)
    }
    @IBAction func addLikeAction(_ sender: Any) {
        presenter?.addLike(true, comment: "", sender: (SessionManager.shared.connectedUser?.userID ?? ""), recognition: idReconnnaisance)        
    }
    @IBAction func showOthersAction(_ sender: Any) {
        presenter?.showothersView(with:  presenter?.item(at: indexReconnaissance).recepiants ?? [])
    }
    @IBAction func showlikeAction(_ sender: Any) {
        presenter?.showlikeView(with: presenter?.item(at: indexReconnaissance).userLikesInfo ?? [])
    }
    @IBAction func showPhotoAction(_ sender: Any) {
        presenter?.showPhotoView(with: presenter?.item(at: indexReconnaissance).urlFiles ?? [])
    }
}

extension ReconnaissancesViewController: UITableViewDataSource, UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItemsReconnaisance ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: ReconnaissanceTableViewCell.self)) as! ReconnaissanceTableViewCell
        cell.reconnaissance = presenter?.item(at: indexPath.row)
        cell.delegate = self
        cell.commentBtn.addTarget(self, action: #selector(showCommentsAction(_:)), for: .touchUpInside)
        cell.likeBtn.addTarget(self, action: #selector(addLikeAction(_:)), for: .touchUpInside)
        cell.recepiantUsers.addTarget(self, action: #selector(showOthersAction(_:)), for: .touchUpInside)
        cell.listeLikeBtn.addTarget(self, action: #selector(showlikeAction(_:)), for: .touchUpInside)
        cell.listePhotoBtn.addTarget(self, action: #selector(showPhotoAction(_:)), for: .touchUpInside)

        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}


extension ReconnaissancesViewController: PresenterToViewReconnaissanceProtocol {
    func addLikeSucceeded() {
        self.hideHUD()
    }
    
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

extension ReconnaissancesViewController: ReconnaissancesDelegate {
    func didSelect(reconnnaisanceId: String) {
        idReconnnaisance = reconnnaisanceId
        indexReconnaissance = presenter?.getAllItems().firstIndex(where: {$0.id == reconnnaisanceId}) ?? 0
    }
    
}
