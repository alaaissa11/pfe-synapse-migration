//
//  TypeViewController.swift
//  Synapse
//
//  Created by macbook on 8/6/2022.
//

import UIKit

enum HistoryType: String{
    case all
    case sent
    case recieved
    
    var localizedString: String {
        switch self {
        case .all:
            return StringsLinker.HistoryView.historyAllType
        case .sent:
            return StringsLinker.HistoryView.historySentType
        case .recieved:
            return StringsLinker.HistoryView.historyReceivedType
        }
    }
  static func histoyTypeWith(localizedString: String) -> HistoryType {
             switch localizedString {
             case HistoryType.all.localizedString:
                 return HistoryType.all
             case HistoryType.sent.localizedString:
                 return HistoryType.sent
             default:
                 return HistoryType.recieved
             }
         }
}

class TypeViewController: UIViewController {
    
    private var type: [HistoryType] = [.all, .sent, .recieved ]
    
    var delegate: HistoryDelegate?


    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var dismissView: UIView!
    @IBOutlet weak var cardView: UIView!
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

extension TypeViewController: UITableViewDelegate, UITableViewDataSource {
    
 
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return type.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

    
        let cell = tableView.dequeueReusableCell(withIdentifier: "FilterTableViewCell", for: indexPath) as! FilterTableViewCell
            cell.label.text = type[indexPath.row].localizedString

        return cell
       
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        delegate?.didSelectType(type: type[indexPath.row] )
            dismiss(animated: true, completion: nil)
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 58
    }
  
 
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
    
}
