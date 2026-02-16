//
//  FiltreViewController.swift
//  Synapse
//
//  Created by macbook on 7/7/2022.
//

import UIKit

enum FiltrePeriod: String{
    case thisMonth
    case lastMonth
    case last3Months

    var localizedString: String {
        switch self {
        case .thisMonth:
            return StringsLinker.FilterLabel.thisMonth
        case .lastMonth:
            return StringsLinker.FilterLabel.lastMonth
        case .last3Months:
            return StringsLinker.FilterLabel.last3Months
        }
    }
  static func dietWithoutResidueOptionWith(localizedString: String) -> FiltrePeriod {
             switch localizedString {
             case FiltrePeriod.thisMonth.localizedString:
                 return FiltrePeriod.thisMonth
             case FiltrePeriod.lastMonth.localizedString:
                 return FiltrePeriod.lastMonth
             default:
                 return FiltrePeriod.last3Months
             }
         }
}

class FiltreViewController: UIViewController {
    
    private var period: [FiltrePeriod] = [.thisMonth, .lastMonth, .last3Months ]
    var delegate: TopAppreciatedDelegate?

    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var dismissView: UIView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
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
        tableView.register(UINib(nibName: "FilterTableViewCell", bundle: nil), forCellReuseIdentifier: "FilterTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
        
    }
}

extension FiltreViewController: UITableViewDelegate, UITableViewDataSource {
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return period.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "FilterTableViewCell", for: indexPath) as! FilterTableViewCell
        cell.label.text = period[indexPath.row].localizedString
        
        return cell
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        delegate?.didSelect(period: period[indexPath.row] )
        dismiss(animated: true, completion: nil)
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 58
    }
    
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}



