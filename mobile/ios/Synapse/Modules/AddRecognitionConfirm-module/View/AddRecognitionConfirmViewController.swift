//
//  AddRecognitionConfirmViewController.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit
import Alamofire

class AddRecognitionConfirmViewController: UIViewController {
    
    
    var presenter: ViewToPresenterAddRecognitionConfirmProtocol?
    var recepiant: String = ""

    @IBOutlet weak var confirmBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    var recognitionToAdd: AddRecogModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        setupUI()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.TabBarView.tabRecognition)
    }
    func setupUI(){
        confirmBtn.roundCorners(.allCorners, radius: 8 )
        cancelBtn.roundCorners(.allCorners, radius: 8)
        
    }
    func setupTableView(){
        tableView.register(UINib(nibName: "TitleAddRecognitionTableViewCell", bundle: nil), forCellReuseIdentifier: "TitleAddRecognitionTableViewCell")
        tableView.register(UINib(nibName: "ReconnaissanceTableViewCell", bundle: nil), forCellReuseIdentifier: "ReconnaissanceTableViewCell")
        
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    
    @IBAction func cancelAction(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    @IBAction func confirmAction(_ sender: Any) {
        addRecognition(with: recognitionToAdd?.files ?? [])
    }
    
   

}


extension AddRecognitionConfirmViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
        }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "ReconnaissanceTableViewCell", for: indexPath) as! ReconnaissanceTableViewCell
        
   
        let mutableAttributedString = NSMutableAttributedString()
        let mutableAttributedString2 = NSMutableAttributedString()
        
        let userRecepiant = (recognitionToAdd?.selectedUsers[0].nom ?? "") + " " + (recognitionToAdd?.selectedUsers[0].prenom ?? "")
      
        if (recognitionToAdd?.selectedUsers.count ?? 0 > 1){
            cell.userImageView.image = UIImage(named: "GroupUser")

        let myAttributeRecepiant = [ NSAttributedString.Key.foregroundColor: UIColor.black , NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 14.0)!]
            let nbrRecepiant = (recognitionToAdd?.selectedUsers.count ?? 0) - 1
            if nbrRecepiant > 1 {
         recepiant =  " " + StringsLinker.RecognitionView.recognitionAnd + String(nbrRecepiant) + " " + StringsLinker.RecognitionView.recognitionOthers
            }else{
         recepiant = " " + StringsLinker.RecognitionView.recognitionAnd + String(nbrRecepiant) + " " + StringsLinker.RecognitionView.recognitionOther
            }
        let myAttributeRecepiantCount = [ NSAttributedString.Key.foregroundColor: UIColor(red:53/255, green:56/255, blue:63/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Geoma Light Demo", size: 11.0)!]
            
            let myAttrString6 = NSAttributedString(string: userRecepiant, attributes: myAttributeRecepiant)
            let myAttrString7 = NSAttributedString(string: recepiant, attributes: myAttributeRecepiantCount)

            mutableAttributedString2.append(myAttrString6)
            mutableAttributedString2.append(myAttrString7)
            cell.recepiantUsers.setAttributedTitle(mutableAttributedString2, for: .normal)
        } else {
            cell.recepiantUsers.setTitle(userRecepiant, for: .normal)
            
            if let image = recognitionToAdd?.selectedUsers.first?.photoProfile {
                cell.userImageView.imageFromUrl(urlString: image)
            }else {
                cell.userImageView.image = UIImage(named: "defaultUser")
            }
        }
        
        let myString0 = StringsLinker.RecognitionView.recognitionReceived + " "
        let myAttribute0 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
        
        let myString1 = "\(recognitionToAdd?.points ?? 0)"
        let myAttribute1 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
        
        let myString2 = " " + StringsLinker.RecognitionView.recognitionPointsFor + " "
        let myAttribute2 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1)   , NSAttributedString.Key.font: UIFont(name: "Geoma Regular Demo", size: 12.0)!]
        
        let myString3 = recognitionToAdd?.selectedType?.libelle ?? ""
        let myAttribute3 = [ NSAttributedString.Key.foregroundColor: UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
        
        let myString4 = " " + StringsLinker.RecognitionView.recognitionFrom + " "
        let myAttribute4 = [ NSAttributedString.Key.foregroundColor: UIColor(red:151/255, green:151/255, blue:151/255, alpha: 1) , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
       
        let myString5 =  (SessionManager.shared.connectedUser?.prenom ?? "") + " " + (SessionManager.shared.connectedUser?.nom ?? "")
        let myAttribute5 = [ NSAttributedString.Key.foregroundColor: UIColor.black  , NSAttributedString.Key.font: UIFont(name: "Arial", size: 12.0)!]
        
        let myAttrString0 = NSAttributedString(string: myString0, attributes: myAttribute0)
        let myAttrString1 = NSAttributedString(string: myString1, attributes: myAttribute1)
        let myAttrString2 = NSAttributedString(string: myString2, attributes: myAttribute2)
        let myAttrString3 = NSAttributedString(string: myString3, attributes: myAttribute3)
        let myAttrString4 = NSAttributedString(string: myString4, attributes: myAttribute4)
        let myAttrString5 = NSAttributedString(string: myString5, attributes: myAttribute5)
       
        
        mutableAttributedString.append(myAttrString0)
        mutableAttributedString.append(myAttrString1)
        mutableAttributedString.append(myAttrString2)
        mutableAttributedString.append(myAttrString3)
        mutableAttributedString.append(myAttrString4)
        mutableAttributedString.append(myAttrString5)
 
        
        cell.descriptionLabel.attributedText  = mutableAttributedString
        //files
        if (recognitionToAdd?.files.count ?? 0) > 1{
            cell.fileLabel.text = String(recognitionToAdd?.files.count ?? 0) + " Photos"
        }else{
            cell.fileLabel.text = String(recognitionToAdd?.files.count ?? 0) + " Photo"
        }
        //comments
        if recognitionToAdd?.comment != ""{
            cell.commentLabel.text = "1 " + StringsLinker.RecognitionView.recognitionComment
        }else{
            cell.commentLabel.text = "0 " + StringsLinker.RecognitionView.recognitionComment
        }
        //like
        cell.likeLabel.text = "0 " + StringsLinker.RecognitionView.recognitionLike
        cell.dateLabel.text = "now"
        cell.recepiantUsers.isEnabled = false
        //images sender
        if let image1 = SessionManager.shared.connectedUser?.photoProfile {
            cell.senderImageView.imageFromUrl(urlString: image1)
        }else {
            cell.senderImageView.image = UIImage(named: "defaultUser")
        }
   
        return cell
    }
    
    
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: TitleAddRecognitionTableViewCell.self)) as! TitleAddRecognitionTableViewCell
        cell.titleLabel.text = StringsLinker.RecognitionView.recognitionPreview
            return cell
        }
        
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 137
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 39
        
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension AddRecognitionConfirmViewController: PresenterToViewAddRecognitionConfirmProtocol {
    
}

extension AddRecognitionConfirmViewController{
    func addRecognition(with files: [UIImage]) {
        guard let userId = SessionManager.shared.connectedUser?.userID else {return}
        let url = ConnectionManager.APIBasePath() + "api/Recognition/AddRecognition"
        let selectedUsersId = recognitionToAdd?.selectedUsers.compactMap({ user in
            return user.userID
        })
        self.showHud()
        let parameters : Parameters = [  "senderId": userId,
                                         "recognitionTypeId": recognitionToAdd?.selectedType?.id ?? "",
                                         "points": recognitionToAdd?.points ?? 0,
                                         "comment": recognitionToAdd?.comment ?? "",
                                         "visible": recognitionToAdd?.isVisible ?? false,
                                         "recepiantUsers": selectedUsersId ?? [],
                                         "files": files]
        AF.upload(multipartFormData: {[weak self] multipart in
            for file in files {
                multipart.append(file.jpegData(compressionQuality: 0.5) ?? Data(), withName:"files", fileName: "\(Date().timeIntervalSince1970).jpg", mimeType: "image/jpg")
            }
            
            multipart.append(userId.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "senderId")
            multipart.append((self?.recognitionToAdd?.selectedType?.id ?? "").data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "recognitionTypeId")
            multipart.append("\(self?.recognitionToAdd?.points ?? 0)".data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "points")
            multipart.append((self?.recognitionToAdd?.comment ?? "").data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "comment")
            multipart.append("\(self?.recognitionToAdd?.isVisible ?? false)".data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "visible")
            if let users = selectedUsersId {
                for user in users {
                    multipart.append(user.data(using: String.Encoding.utf8, allowLossyConversion: false)!, withName: "recepiantUsers")
                }
            }
        }, to: url, method: .post).response { [weak self] response in
            switch response.result {
            case .success(let value):
                if let result = value {
                    do {
                        let jsonDecoder = JSONDecoder()
                        let id = try jsonDecoder.decode([String].self, from: result)
                        print(id)
                        self?.view.window?.showToast(toastMessage: StringsLinker.AddRecognitionView.addRecognitionToast, duration: 1.1)

                        self?.navigationController?.popViewControllers(viewsToPop: 3)
                        self?.hideHUD()
//                        self.presenter?.didRetrieveFeed(feed)
                    } catch {
                        print(error)
                        self?.hideHUD()
                        self?.navigationController?.popViewControllers(viewsToPop: 3)
//                        self.presenter?.onError()
                    }
                } else {
                    print("error")
                    self?.hideHUD()
                    self?.navigationController?.popViewControllers(viewsToPop: 3)
//                    self.presenter?.onError()
                }
                
            case .failure(let error):
                print(error)
                self?.hideHUD()
                self?.navigationController?.popViewControllers(viewsToPop: 3)
//                self.presenter?.onError()
            }
        }
//        AF.request(url, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: []).response {[weak self] response in
//
//        }
    }
}
