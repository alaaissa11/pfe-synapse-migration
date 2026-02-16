//
//  TopAppreciatedViewController.swift
//  Synapse
//
//  Created by macbook on 1/6/2022.
//

import UIKit

protocol TopAppreciatedDelegate{
    func didSelect(period: FiltrePeriod)

}

class TopAppreciatedViewController: UIViewController {

    var presenter: ViewToPresenterTopAppreciatedProtocol?

    var month: Int = 0
    var year: Int = 0
    
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var fitreBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText("Leaderboard")
        setupUI()
    }
    
    func setupUI(){
        let date = Date()
        let calendarDate = Calendar.current.dateComponents([.day, .year, .month], from: date)
        month = calendarDate.month ?? 0
       year = calendarDate.year ?? 0
        presenter?.getTopAppreciatedListFiltredAPI(month, year: year)
        let attributedText = NSAttributedString(string: "Filtre", attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
        fitreBtn.setAttributedTitle(attributedText, for: .normal)
        fitreBtn.roundCorners(.allCorners, radius: 4)
        titleLabel.text = StringsLinker.LeaderBoardView.appreciated
     
        if #unavailable(iOS 15.0) {
            fitreBtn.setImage(UIImage(systemName: "chevron.down"), for: .normal)
            fitreBtn.titleLabel?.textColor = UIColor.black
            fitreBtn.contentHorizontalAlignment = .left
            fitreBtn.semanticContentAttribute = .forceRightToLeft
            fitreBtn.backgroundColor = UIColor.white
            fitreBtn.translatesAutoresizingMaskIntoConstraints = false
        }else {
            var config = UIButton.Configuration.filled()
            config.image = UIImage(systemName: "chevron.down")?.withRenderingMode(UIImage.RenderingMode.alwaysTemplate)
            config.imageColorTransformer = UIConfigurationColorTransformer {
                   _ in
                      return UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1)
                }
            config.baseForegroundColor = UIColor.black
            config.baseBackgroundColor = UIColor.white
            config.imagePadding = 5
            config.imagePlacement = .trailing
            config.preferredSymbolConfigurationForImage
              = UIImage.SymbolConfiguration(scale: .medium)
            fitreBtn.configuration = config
        }
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: "LeadboardTableViewCell", bundle: nil), forCellReuseIdentifier: "LeadboardTableViewCell")
   
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    @IBAction func filtreAction(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "Leadboard", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: "FiltreViewController") as! FiltreViewController
        vc.delegate = self
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
    }
    
    
 

}


extension TopAppreciatedViewController: UITableViewDelegate , UITableViewDataSource {
    
 
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItemsTopAppreciated ?? 0

      }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "LeadboardTableViewCell", for: indexPath) as! LeadboardTableViewCell
        if (indexPath.row == 0) {
            cell.roundView.isHidden = true
            cell.firstImageView.isHidden = false
            cell.topAppreciated = presenter?.itemTopAppreciated(at: indexPath.row)
            
        }else{
            cell.roundView.isHidden = false
            cell.firstImageView.isHidden = true
            cell.topAppreciated = presenter?.itemTopAppreciated(at: indexPath.row)
            cell.range.text = "\(indexPath.row + 1)"
        }
        return cell
        
    }
    

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension TopAppreciatedViewController: PresenterToViewTopAppreciatedProtocol {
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


extension TopAppreciatedViewController: TopAppreciatedDelegate{
    func didSelect(period: FiltrePeriod) {
        let calendar = Calendar.current
        let attributedText = NSAttributedString(string: period.localizedString, attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
        fitreBtn.setAttributedTitle(attributedText, for: .normal)
        
        if period == .thisMonth{
            let date = Date()
            var calendarDate = Calendar.current.dateComponents([.day, .year, .month], from: date)
             month = calendarDate.month ?? 0
            year = calendarDate.year ?? 0
            presenter?.getTopAppreciatedListFiltredAPI(month, year: year)
            tableView.reloadData()
            
        }else if period == .lastMonth{
            let calendarDate = calendar.date(byAdding: .month, value: -1, to: Date())
            month = calendar.component(.month, from: calendarDate ?? Date())
            year = calendar.component(.year, from: calendarDate ?? Date())
            presenter?.getTopAppreciatedListFiltredAPI(month, year: year)

            tableView.reloadData()
    
        }else{
            let calendarDate = calendar.date(byAdding: .month, value: -3, to: Date())
            month = calendar.component(.month, from: calendarDate ?? Date())
            year = calendar.component(.year, from: calendarDate ?? Date())
            presenter?.getTopAppreciatedListFiltredAPI(month, year: year)

            tableView.reloadData()
        }
        
        
    }
        }
