//
//  CompanyViewController.swift
//  Synapse
//
//  Created by macbook on 28/7/2022.
//

import UIKit

class CompanyViewController: UIViewController {
    
    var presenter: ViewToPresenterCompanyProtocol?
    
    @IBOutlet weak var sousTitleLabel: UILabel!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var nextBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    var selectedCompany : Company? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUIViews()
        setUpTableView()
    }
    
    func setUpUIViews(){
        nextBtn.setTitle(StringsLinker.CompanyView.companyBtn, for: .normal)
        titleLabel.text = StringsLinker.CompanyView.companyTitle
        sousTitleLabel.text = StringsLinker.CompanyView.companySousTitle
        nextBtn.roundCorners(.allCorners, radius: 6)
    }
    
    func setUpTableView(){
        tableView.register(UINib(nibName: Cells.companyTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.companyTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    @IBAction func nextAction(_ sender: Any) {
        guard let selected = selectedCompany else {
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.errorMessage.missingSelectedCompany)
            return
        }
        SessionManager.shared.saveSelectedCompany(company: selected)
        if let user = selected.user {
            SessionManager.shared.saveConnectedUser(user: user)
        }
        self.navigationController?.pushViewController(TabBarController(), animated: true)
    }
}

extension CompanyViewController: UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.companyTableViewCell, for: indexPath) as! CompanyTableViewCell
        cell.company = presenter?.item(at: indexPath.row)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cell = tableView.cellForRow(at: indexPath) as! CompanyTableViewCell
        cell.cardView.backgroundColor = UIColor(red:255/255, green:206/255, blue:40/255, alpha: 1)
        cell.nameLabel.textColor = UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1)
        cell.companyImage.image = Images.bleuCompany
        selectedCompany = presenter?.item(at: indexPath.row)
    }
    
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        let cell = tableView.cellForRow(at: indexPath) as! CompanyTableViewCell
        cell.cardView.backgroundColor = UIColor.white
        cell.nameLabel.textColor = UIColor.label
        cell.companyImage.image = Images.greenCompany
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
