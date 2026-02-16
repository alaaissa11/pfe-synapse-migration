//
//  PeriodViewController.swift
//  Synapse
//
//  Created by macbook on 7/6/2022.
//

import UIKit



enum HistoryPeriod {
      case thisWeek
      case lastMonth
      case last3Months

      var localizedString: String {
          switch self {
          case .thisWeek:
              return StringsLinker.FilterLabel.thisWeek
          case .lastMonth:
              return StringsLinker.FilterLabel.lastMonth
          case .last3Months:
              return StringsLinker.FilterLabel.last3Months
          }
      }
    static func dietWithoutResidueOptionWith(localizedString: String) -> HistoryPeriod {
               switch localizedString {
               case HistoryPeriod.thisWeek.localizedString:
                   return HistoryPeriod.thisWeek
               case HistoryPeriod.lastMonth.localizedString:
                   return HistoryPeriod.lastMonth
               default:
                   return HistoryPeriod.last3Months
               }
           }
}
class PeriodViewController: UIViewController {
    private var period: [HistoryPeriod] = [.thisWeek, .lastMonth, .last3Months ]
    
    var delegate: HistoryDelegate?


    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var dismissView: UIView!
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()

    }
    
    func setupUI(){
        let gesture = UITapGestureRecognizer(target: self, action: #selector(self.closeViewController))
        dismissView.addGestureRecognizer(gesture)
        cardView.roundCorners([.topRight , .topLeft], radius: 8)
        titleLabel.text = StringsLinker.HistoryView.historyPeriod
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

extension PeriodViewController: UITableViewDelegate, UITableViewDataSource {
    
 
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return period.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "FilterTableViewCell", for: indexPath) as! FilterTableViewCell
        cell.label.text = period[indexPath.row].localizedString


        return cell
 
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

            delegate?.didSelect(period: period[indexPath.row])
            dismiss(animated: true, completion: nil)
    }
    
 
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 58
    }
  
 
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}



