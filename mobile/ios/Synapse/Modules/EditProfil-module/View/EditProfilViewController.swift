//
//  EditProfilViewController.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit


class EditProfilViewController: UIViewController {
    
    var presenter: ViewToPresenterEditProfilProtocol?
    let imagePicker = UIImagePickerController()
    var user = SessionManager.shared.connectedUser
    var hasValidBio = true
    var selectedImage : UIImage?

    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(false, animated: true)
        self.setCustomTitleNavigationBarText(StringsLinker.EditProfilView.editProfilTitle)
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.editProfilSectionTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.editProfilSectionTableViewCell)
        tableView.register(UINib(nibName: Cells.editPhotoTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.editPhotoTableViewCell)
        tableView.register(UINib(nibName: Cells.editProfilTextFieldTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.editProfilTextFieldTableViewCell)
        tableView.register(UINib(nibName: Cells.editBioTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.editBioTableViewCell)
        tableView.register(UINib(nibName: Cells.editPtofilButtonTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.editPtofilButtonTableViewCell)
        
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    @objc func showSource() {
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        imagePicker.delegate = self
        let cameraAction = UIAlertAction(title: StringsLinker.EditProfilView.camera, style: .default) { (action) in
            self.imagePicker.sourceType = UIImagePickerController.SourceType.camera
            self.present(self.imagePicker, animated: true, completion: nil)
        }
        let gallerieAction = UIAlertAction(title: StringsLinker.EditProfilView.gallerie, style: .default) { (action) in
            self.imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            self.present(self.imagePicker, animated: true, completion: nil)
        }
        let cancelAction = UIAlertAction(title: StringsLinker.GeneralButton.cancelButton, style: .cancel)
        alertController.addAction(cameraAction)
        alertController.addAction(gallerieAction)
        alertController.addAction(cancelAction)
        alertController.view.tintColor = .navyBlueColor
        self.present(alertController, animated: true)
    }

    
    @IBAction func editBtnAction(_ sender: Any) {
        if hasValidBio  {
            presenter?.userUpdateAPI(user?.nom ?? "", prenom: user?.prenom ?? "", bio: user?.bio ?? "", photoProfile: selectedImage ?? UIImage())
            self.tableView.reloadData()
        } else {
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.errorMessage.missingFieldsError)
        }
    }
}


extension EditProfilViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
       return 5
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 1 ? 2 : 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        switch indexPath.section {
        case 0 :
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.editPhotoTableViewCell, for: indexPath) as! EditPhotoTableViewCell
            cell.editPictureBtn.addTarget(self, action: #selector(showSource), for: .touchUpInside)
            if let image = self.selectedImage {
                cell.avatarImage.image = image
            } else {
                cell.avatarImage.imageFromUrl(urlString: user?.photoProfile ?? "")
            }
            return cell
            
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.editProfilTextFieldTableViewCell, for: indexPath) as! EditProfilTextFieldTableViewCell
            let placeholder = indexPath.row == 0 ? StringsLinker.EditProfilView.editProfilFirstName : StringsLinker.EditProfilView.editProfilLastName
            cell.textField.placeholder = placeholder
            cell.textField.text = indexPath.row == 0 ? user?.prenom : user?.nom
            cell.textField.textColor = UIColor.gray
            cell.textField.isEnabled = false
            cell.textField.isUserInteractionEnabled = false
            cell.textField.backgroundColor = .clear
            return cell
            
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.editProfilTextFieldTableViewCell, for: indexPath) as! EditProfilTextFieldTableViewCell
            cell.textField.placeholder = StringsLinker.EditProfilView.editProfilFunction
            cell.textField.text = user?.function?.description
            cell.textField.textColor = UIColor.gray
            cell.textField.isEnabled = false
            cell.textField.isUserInteractionEnabled = false
            cell.textField.backgroundColor = .clear
            return cell
            
        case 3 :
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.editBioTableViewCell, for: indexPath) as! EditBioTableViewCell
            cell.textField.keyboardType = .default
            cell.textField.text = user?.bio
            cell.textField.placeholder = "Bio"
            cell.textField.delegate = self
            cell.textField.isSecureTextEntry = false
            cell.textField.tag = 109
            return cell
            
        default :
            let cell = tableView.dequeueReusableCell(withIdentifier: Cells.editPtofilButtonTableViewCell, for: indexPath) as! EditPtofilButtonTableViewCell
            cell.btn.addTarget(self, action: #selector(editBtnAction(_:)), for: .touchUpInside)
            cell.btn.setTitle(StringsLinker.GeneralButton.saveButton, for: .normal)
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        
        if (section == 1) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: EditProfilSectionTableViewCell.self)) as! EditProfilSectionTableViewCell
             cell.label.text = StringsLinker.EditProfilView.editProfilFullName
 
            return cell
        }
        if (section == 2) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: EditProfilSectionTableViewCell.self)) as! EditProfilSectionTableViewCell
             cell.label.text = StringsLinker.EditProfilView.editProfilFunction

            return cell
        }
     
        if (section == 3) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: EditProfilSectionTableViewCell.self)) as! EditProfilSectionTableViewCell
             cell.label.text = "Bio"

            return cell
        }
           return nil
        }
        
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return section == 0 ? 0 : 41
    }
  
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}


extension EditProfilViewController : UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imagePicker.dismiss(animated: true, completion: nil)
        guard let selectedImage = info[.originalImage] as? UIImage else {
            print("Image not found!")
            return
        }
        self.selectedImage = selectedImage
        tableView.reloadData()
    }
}



extension EditProfilViewController: UITextFieldDelegate {
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch textField.tag {

        case 109 :
            user?.bio = textField.text ?? ""

        default:
            print("error")
        }
    }
}

extension EditProfilViewController: PresenterToViewEditProfilProtocol {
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
    
    func updateSucceeded() {
        self.hideHUD()
        self.view.window?.showToast(toastMessage: StringsLinker.EditProfilView.editProfilToast, duration: 1.1)
        self.tableView.reloadData()
        self.navigationController?.popViewController(animated: true)
    }
}
