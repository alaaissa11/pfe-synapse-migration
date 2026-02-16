//
//  HistoryViewController.swift
//  Synapse
//
//  Created by macbook on 6/6/2022.
//

import UIKit
import RESegmentedControl

protocol HistoryDelegate{
    func didSelect(period: HistoryPeriod)
    func didSelectType(type: HistoryType)

}

class HistoryViewController: UIViewController {
    var presenter: ViewToPresenterHistoryProtocol?

    @IBOutlet weak var tableView: UITableView!
    var selectedIndex = 0
    let items = ["Points", StringsLinker.HistoryView.historyGifts]
    var segmentItems: [SegmentModel] {
        return items.map({ SegmentModel(title: $0, imageName: $0) })
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupSegmentControl()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.HistoryView.historyTitle)
        presenter?.viewDidLoad()
    }
    
    func setupTableView(){
        
        tableView.register(UINib(nibName: "HistoryPointTableViewCell", bundle: nil), forCellReuseIdentifier: "HistoryPointTableViewCell")
        tableView.register(UINib(nibName: "GiftRedeemedTableViewCell", bundle: nil), forCellReuseIdentifier: "GiftRedeemedTableViewCell")
        tableView.register(UINib(nibName: "FilterPointsTableViewCell", bundle: nil), forCellReuseIdentifier: "FilterPointsTableViewCell")
        tableView.register(UINib(nibName: "FilterGiftsTableViewCell", bundle: nil), forCellReuseIdentifier: "FilterGiftsTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
        
    }
    
    @IBOutlet weak var materialSegmentedControl: RESegmentedControl!{
        didSet {
            let preset = MaterialPreset(backgroundColor: .clear, tintColor: .deepGreen )
            materialSegmentedControl.configure(segmentItems: segmentItems,preset: preset)
            materialSegmentedControl.preset.segmentItemStyle.font = UIFont.applyFont(font: .geomaRegularDemo, size: 14)
            materialSegmentedControl.preset.selectedTextFont = UIFont.applyFont(font: .geomaRegularDemo, size: 14)
            materialSegmentedControl.preset.segmentItemStyle.textColor = UIColor(red: 200.0 / 255.0, green: 200.0 / 255.0, blue: 200.0 / 255.0, alpha: 1)
            materialSegmentedControl.preset.segmentItemStyle.tintColor = UIColor(red: 200.0 / 255.0, green: 200.0 / 255.0, blue: 200.0 / 255.0, alpha: 1)
            materialSegmentedControl.preset.segmentSelectedItemStyle.backgroundColor = .clear
            materialSegmentedControl.preset.selectedSegmentItemColor = .deepGreen

            }
    }
    
    @IBAction func filterPeriod(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "History", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: "PeriodViewController") as! PeriodViewController
        vc.delegate = self
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
        
    }
    @IBAction func filterType(_ sender: Any) {
        let storyboard: UIStoryboard = UIStoryboard(name: "History", bundle: nil)
        let vc  = storyboard.instantiateViewController(withIdentifier: "TypeViewController") as! TypeViewController
        vc.delegate = self
        vc.modalPresentationStyle = .overCurrentContext
        vc.modalTransitionStyle = .crossDissolve
        present(vc, animated: true)
        
    }
   
    func setupSegmentControl() {
        materialSegmentedControl.addTarget(self, action: #selector(segmentControlValueChanged), for: .valueChanged)

    }
    @objc func segmentControlValueChanged() {
        selectedIndex = materialSegmentedControl.selectedSegmentIndex
        tableView.reloadData()
    }


}


extension HistoryViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
       return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if (selectedIndex == 0){
            if (section == 0){
                return 1
            }
            else{
                return presenter?.numberOfItems ?? 0
            }
            
        }
        else {
            if (section == 0){
                return 1
            }
            else{
                return presenter?.numberOfItemsGift ?? 0
            }
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        if (selectedIndex == 0){
            switch indexPath.section {
            case 0:
                let cell = tableView.dequeueReusableCell(withIdentifier: "FilterPointsTableViewCell", for: indexPath) as! FilterPointsTableViewCell
                cell.periodBtn.addTarget(self, action: #selector(filterPeriod(_:)), for: .touchUpInside)
                cell.periodBtn.setTitle(StringsLinker.HistoryView.historyPeriod, for: .normal)
                cell.typeBtn.addTarget(self, action: #selector(filterType(_:)), for: .touchUpInside)

                return cell
            default :
               let cell = tableView.dequeueReusableCell(withIdentifier: "HistoryPointTableViewCell", for: indexPath) as! HistoryPointTableViewCell
                cell.historyPoints = presenter?.itemHistoryPoints(at: indexPath.row )

            return cell
            }
        }else {
            switch indexPath.section {
            case 0:
                let cell = tableView.dequeueReusableCell(withIdentifier: "FilterGiftsTableViewCell", for: indexPath) as! FilterGiftsTableViewCell
                cell.periodBtn.addTarget(self, action: #selector(filterPeriod(_:)), for: .touchUpInside)

                
                return cell
            default :
               let cell = tableView.dequeueReusableCell(withIdentifier: "GiftRedeemedTableViewCell", for: indexPath) as! GiftRedeemedTableViewCell
                
                cell.historyGifts = presenter?.itemHistoryGifts(at: indexPath.row )

            return cell
            }
            
        }
    }
    
 
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
    
        return UITableView.automaticDimension
    }
    
 
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}

extension HistoryViewController: PresenterToViewHistoryProtocol {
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


extension HistoryViewController: HistoryDelegate{
    func didSelectType(type: HistoryType) {
        if (selectedIndex == 0){
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? FilterPointsTableViewCell {
                let attributedText = NSAttributedString(string: type.localizedString, attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
                cell.typeBtn.setAttributedTitle(attributedText, for: .normal)
                presenter?.getFilterItemsHistoryPoints(type: type)
                tableView.reloadData()
            }
        }
    }
    
    func didSelect(period: HistoryPeriod) {
        if (selectedIndex == 0){
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? FilterPointsTableViewCell {
                let attributedText = NSAttributedString(string: period.localizedString, attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
                cell.periodBtn.setAttributedTitle(attributedText, for: .normal)
                presenter?.getFilterItemsHistoryPointPeriod(period: period)
                tableView.reloadData()
            }
        }else {
            if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 0)) as? FilterGiftsTableViewCell {
                let attributedText = NSAttributedString(string: period.localizedString, attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
                cell.periodBtn.setAttributedTitle(attributedText, for: .normal)
                presenter?.getFilterItemsHistoryGift(period: period)
                tableView.reloadData()
            }
        }
    }
}
