//
//  HomeViewController.swift
//  Synapse
//
//  Created by macbook on 11/5/2022.
//

import UIKit
import FirebaseMessaging
import Alamofire

class HomeViewController: UIViewController {
    
    var presenter: ViewToPresenterHomeProtocol?
    
    @IBOutlet weak var pointToGive: UILabel!
    
    @IBOutlet weak var youHaveLabel: UILabel!
    @IBOutlet weak var welcomeLabel: UILabel!
    @IBOutlet weak var pointToSpendLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var detailsBtn: UIButton!
    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupLanguage()
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        saveLastVisitDate()
        presenter?.viewDidLoad()
        presenter?.setGoalViewDidload()
        presenter?.addRecognitionViewDidload()
        setupUI()
    }
    override func viewDidAppear(_ animated: Bool) {
        pointToGive.text = "+ " + "\(SessionManager.shared.connectedUserPoint?.giftedPointsSum ?? 0)" + " " +  StringsLinker.HomeView.homeCardGive
        pointToSpendLabel.text = "\(SessionManager.shared.connectedUserPoint?.collectedPointsSum ?? 0)"
    }
    func saveLastVisitDate() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let date = Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date()
        let today = dateFormatter.date(from: date.toString(dateFormat: "yyyy-MM-dd")) ?? Date()
        if let lastDate = UserDefaults.standard.object(forKey: "LastDate") as? Date {
            if lastDate < today {
                UserDefaults.standard.set(today, forKey: "LastDate")
                reseatGivebalePointApi()
            }
        } else {
            UserDefaults.standard.set(today, forKey: "LastDate")
            reseatGivebalePointApi()
        }
    }
    func setupLanguage(){
        welcomeLabel.text = StringsLinker.HomeView.homeWelcome
        detailsBtn.setTitle(StringsLinker.HomeView.homeDetailsBtn, for: .normal)
        youHaveLabel.text = StringsLinker.HomeView.homeCardHave
    }
    
    func setupUI(){
        imageView.roundCorners(.allCorners, radius: 10)
        imageView.dropImageShadow()
        let imageTap = UITapGestureRecognizer(target: self, action: #selector(self.seeProfilAction(_:)))
        imageView.isUserInteractionEnabled = true
        imageView.addGestureRecognizer(imageTap)
        if let image = SessionManager.shared.connectedUser?.photoProfile {
            imageView.imageFromUrl(urlString: image)
        }else {
            imageView.image = UIImage(named: "defaultUser")
        }
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: .lightGray)
        userNameLabel.text = SessionManager.shared.connectedUser?.prenom
        detailsBtn.roundCorners(.allCorners, radius: 4)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: "SectionHomeTableViewCell", bundle: nil), forCellReuseIdentifier: "SectionHomeTableViewCell")
        tableView.register(UINib(nibName: "NotificationTableViewCell", bundle: nil), forCellReuseIdentifier: "NotificationTableViewCell")
        tableView.register(UINib(nibName: "ObjectifTableViewCell", bundle: nil), forCellReuseIdentifier: "ObjectifTableViewCell")
        tableView.register(UINib(nibName: "RecongintionTableViewCell", bundle: nil), forCellReuseIdentifier: "RecongintionTableViewCell")
        tableView.register(UINib(nibName: "ButtonAddTableViewCell", bundle: nil), forCellReuseIdentifier: "ButtonAddTableViewCell")
        tableView.register(UINib(nibName: "NoDataTableViewCell", bundle: nil), forCellReuseIdentifier: "NoDataTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    @objc func seeMoreAction(_ sender: UIButton) {
        if (sender.tag == 100) {
            presenter?.showNotificationsView(with: presenter?.getAllItemsNotif().reversed() ?? [])
        }
        else if (sender.tag == 101) {
            presenter?.showRecognitionsView()
        }
        else if (sender.tag == 102) {
            if (SessionManager.shared.connectedUser?.function?.responsabilityLevel == 2){
                presenter?.showGoalsView()
            }else{
                presenter?.showGoalsManagerView()
            }
        }
    }
    
    func reseatGivebalePointApi(){
        
        let parameters : Parameters = [
            "userId" : (SessionManager.shared.connectedUser?.userID ?? ""),
        ]
        
        AF.request(ConnectionManager.APIBasePath() + APIURL.reseatGivebalePoint, method: .post, parameters: parameters, encoding: JSONEncoding.default).responseJSON {response in
            if response.response?.statusCode == 200 {
                if let data = response.data {
                    if let reseatPoints = try? JSONDecoder().decode(Bool.self, from: data) {
                    } else {
                    }
                } else {
                }
            } else {
                
            }
        }.cURLDescription { curl in
            print(curl)
        }
        
        
    }
    
    
    @objc func seeProfilAction(_ sender: UITapGestureRecognizer) {
        presenter?.showProfilView()
    }
    
    @IBAction func addRecognitionAction(_ sender: Any) {
        presenter?.showAddRecognitionView(with: presenter?.getAllItemsUser() ?? [], isGoal: false)
    }
    
    @IBAction func setGoalAction(_ sender: Any) {
        presenter?.showSetGoalView(with: presenter?.getAllItemsTeam() ?? [], isGoal: true)
    }
    
    @IBAction func historyAction(_ sender: Any) {
        presenter?.showHistoryView()
    }
    
}


extension HomeViewController: UITableViewDelegate , UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (section == 0){
            return 1
        }
        if (section == 1){
            return 2
        }
        else {
            if (SessionManager.shared.connectedUser?.function?.responsabilityLevel == 2){
                return 1
            }else {
                return 2
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            if presenter?.numberOfItems ?? 0 > 0{
                let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationTableViewCell", for: indexPath) as! NotificationTableViewCell
                cell.notification = presenter?.getAllItemsNotif().reversed() ?? []
                
                return cell
                
            }else{
                let cell = tableView.dequeueReusableCell(withIdentifier: "NoDataTableViewCell", for: indexPath) as! NoDataTableViewCell
                cell.noDataLabel.text = "You don't have notifications for the moment"
                cell.noDataLabel.text = StringsLinker.HomeView.homeNoNotif
                return cell
            }
        case 1:
            switch indexPath.row {
            case 0:
                let cell = tableView.dequeueReusableCell(withIdentifier: "RecongintionTableViewCell", for: indexPath) as! RecongintionTableViewCell
                cell.reconnaissance = presenter?.getAllItems() ?? []
                
                return cell
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: "ButtonAddTableViewCell", for: indexPath) as! ButtonAddTableViewCell
                cell.button.setTitle("Add recognition", for: .normal)
                cell.button.setTitle(StringsLinker.HomeView.homeAddRecognition, for: .normal)
                cell.button.titleLabel?.font = .applyFont(font: .geomaRegularDemo, size: 12)
                cell.button.addTarget(self, action: #selector(addRecognitionAction(_:)), for: .touchUpInside)
                return cell
            }
        default :
            switch indexPath.row {
            case 0:
                if presenter?.numberOfItemsGoals ?? 0 > 0 {
                    let cell = tableView.dequeueReusableCell(withIdentifier: "ObjectifTableViewCell", for: indexPath) as! ObjectifTableViewCell
                    cell.goal = presenter?.getAllItemsGoals() ?? []
                    return cell
                }else{
                    let cell = tableView.dequeueReusableCell(withIdentifier: "NoDataTableViewCell", for: indexPath) as! NoDataTableViewCell
                    cell.noDataLabel.text = "You don't have goals for the moment"
                    cell.noDataLabel.text = StringsLinker.HomeView.homeNoObjectives
                    return cell
                }
            default :
                let cell = tableView.dequeueReusableCell(withIdentifier: "ButtonAddTableViewCell", for: indexPath) as! ButtonAddTableViewCell
                cell.button.setTitle(StringsLinker.HomeView.homeSetGoalBtn, for: .normal)
                cell.button.titleLabel?.font = .applyFont(font: .geomaRegularDemo, size: 12)
                cell.button.addTarget(self, action: #selector(setGoalAction(_:)), for: .touchUpInside)
                
                return cell
            }
            
        }
        
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if (section == 0){
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionHomeTableViewCell.self)) as! SectionHomeTableViewCell
            cell.titleSection.text = "Notifications"
            cell.seeMoreBtn.tag = 100
            cell.seeMoreBtn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
            cell.seeMoreBtn.setTitle(StringsLinker.GeneralButton.seeAllButton, for: .normal)
            
            return cell
        }
        if (section == 1) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionHomeTableViewCell.self)) as! SectionHomeTableViewCell
            cell.titleSection.text = "Recent recognitions"
            cell.titleSection.text = StringsLinker.HomeView.homeRecognition
            cell.seeMoreBtn.tag = 101
            cell.seeMoreBtn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
            cell.seeMoreBtn.setTitle(StringsLinker.GeneralButton.seeAllButton, for: .normal)
            
            return cell
        }
        if (section == 2) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionHomeTableViewCell.self)) as! SectionHomeTableViewCell
            cell.titleSection.text = "Recent objectives"
            cell.titleSection.text = StringsLinker.HomeView.homeObjectives
            cell.seeMoreBtn.tag = 102
            cell.seeMoreBtn.addTarget(self, action: #selector(seeMoreAction(_:)), for: .touchUpInside)
            cell.seeMoreBtn.setTitle(StringsLinker.GeneralButton.seeAllButton, for: .normal)
            return cell
        }
        
        return nil
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 0 : return 106
        case 1 :
            switch indexPath.row {
            case 0 : if (presenter?.numberOfItemsReconnaisance == 0) {return 60}else {return 137}
            default : return 58
            }
        default :
            switch indexPath.row {
            case 0 : if (presenter?.numberOfItemsGoals == 0) {return 106}else {return 163}
            default : return 58
            }
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 41
        
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension HomeViewController: PresenterToViewHomeProtocol {
    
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


extension UINavigationController {
    
    func popToViewController(ofClass: AnyClass, animated: Bool = true) {
        if let vc = viewControllers.filter({$0.isKind(of: ofClass)}).last {
            popToViewController(vc, animated: animated)
        }
    }
    
    func popViewControllers(viewsToPop: Int, animated: Bool = true) {
        if viewControllers.count > viewsToPop {
            let vc = viewControllers[viewControllers.count - viewsToPop - 1]
            popToViewController(vc, animated: animated)
        }
    }
    
}
