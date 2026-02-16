//
//  AddRecognitionDetailsViewController.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit
import Alamofire

protocol AddRecognitionDetailsDelegate {
    func didSelect(type: RecognitionType)
    func pointsDidChange(points: Int)
    func commentDidChange(text: String)
    func isVisibleDidChange(status: Bool)
    func showPreviewDidChange(status: Bool)
}

struct AddRecogModel{
    var selectedUsers = [User]()
    var selectedType: RecognitionType?
    var points: Int?
    var comment: String?
    var isVisible: Bool = false
    var files: [UIImage] = [UIImage]()
}

var isShowPreviewOn = false

class AddRecognitionDetailsViewController: UIViewController {
    
    var presenter: ViewToPresenterAddRecognitionDetailsProtocol?
    let imagePicker = UIImagePickerController()
    var selectedImages = [UIImage]()
    @IBOutlet weak var continueBtn: UIButton!
    @IBOutlet weak var cancelBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    var recognitionTypes = [RecognitionType](){
        didSet{
            tableView.reloadData()
        }
    }
    
    var recognitionToAdd: AddRecogModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        continueBtn.addTarget(self, action: #selector(continueAction(_:)), for: .touchUpInside)
        presenter?.getReconnaissanceTypes()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        self.setCustomTitleNavigationBarText(StringsLinker.TabBarView.tabRecognition)
    }
    func setupUI(){
        continueBtn.roundCorners(.allCorners, radius: 8)
        cancelBtn.roundCorners(.allCorners, radius: 8)
    }
    
    @IBAction func continueAction(_ sender: Any) {
        if recognitionToAdd?.selectedType != nil {
            guard let recognitionPoints = recognitionToAdd?.points, let userPoints = SessionManager.shared.connectedUserPoint?.giftedPointsSum else { return }
            if recognitionPoints < 1 {
                self.showAlert(with: "" , message: StringsLinker.AddRecognitionView.addRecognitionErrorPoint)
            } else if recognitionPoints > userPoints {
                self.showAlert(with: "" , message: StringsLinker.AddRecognitionView.addRecognitionErrorSolde)
            } else {
                recognitionToAdd?.files = selectedImages
                if isShowPreviewOn {
                    presenter?.showAddRecognitionConfirmView(with: recognitionToAdd)
                } else {
                    self.showHud()
                    continueBtn.isEnabled = false
                    presenter?.addRecognition(with: selectedImages,recognitionToAdd: recognitionToAdd)
                }
            }
            
        }else {
            self.showAlert(with: StringsLinker.PopUpLoginView.errorAlertTitle, message: StringsLinker.GeneralButton.okButton)
        }
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: "SectionRecognitionTableViewCell", bundle: nil), forCellReuseIdentifier: "SectionRecognitionTableViewCell")
        tableView.register(UINib(nibName: "TitleAddRecognitionTableViewCell", bundle: nil), forCellReuseIdentifier: "TitleAddRecognitionTableViewCell")
        tableView.register(UINib(nibName: "RecognitionTypeTableViewCell", bundle: nil), forCellReuseIdentifier: "RecognitionTypeTableViewCell")
        tableView.register(UINib(nibName: "PointsToAddTableViewCell", bundle: nil), forCellReuseIdentifier: "PointsToAddTableViewCell")
        tableView.register(UINib(nibName: "UploadPhotoTableViewCell", bundle: nil), forCellReuseIdentifier: "UploadPhotoTableViewCell")
        tableView.register(UINib(nibName: "AddRecognitionCommentTableViewCell", bundle: nil), forCellReuseIdentifier: "AddRecognitionCommentTableViewCell")
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    @IBAction func cancelAction(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    @objc func showSource() {
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        imagePicker.delegate = self
        let cameraAction = UIAlertAction(title: "Caméra", style: .default) { (action) in
            self.imagePicker.sourceType = UIImagePickerController.SourceType.camera
            self.present(self.imagePicker, animated: true, completion: nil)
        }
        let gallerieAction = UIAlertAction(title: "Gallerie", style: .default) { (action) in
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
}

extension AddRecognitionDetailsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 5
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 1,2,3,4 :
            return 1
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
            
        case 1 :
            let cell = tableView.dequeueReusableCell(withIdentifier: "RecognitionTypeTableViewCell", for: indexPath) as! RecognitionTypeTableViewCell
            cell.types = recognitionTypes
            cell.delegate = self
            return cell
            
        case 2 :
            let cell = tableView.dequeueReusableCell(withIdentifier: "PointsToAddTableViewCell", for: indexPath) as! PointsToAddTableViewCell
            cell.delegate = self
            return cell
            
        case 3 :
            let cell = tableView.dequeueReusableCell(withIdentifier: "UploadPhotoTableViewCell", for: indexPath) as! UploadPhotoTableViewCell
            cell.uploadBtn.addTarget(self, action: #selector(showSource), for: .touchUpInside)
            cell.uploadBtn.setTitle(StringsLinker.AddRecognitionView.addRecognitionUploadBtn, for: .normal)
            cell.images = selectedImages
            cell.delegate = self
            return cell
            
        default :
            let cell = tableView.dequeueReusableCell(withIdentifier: "AddRecognitionCommentTableViewCell", for: indexPath) as! AddRecognitionCommentTableViewCell
            cell.delegate = self
            cell.textField.placeholder = StringsLinker.AddRecognitionView.addRecognitionAddComment
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        if (section == 0) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: TitleAddRecognitionTableViewCell.self)) as! TitleAddRecognitionTableViewCell
            cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionTitle
            return cell
        }
        
        if (section == 1) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionRecognitionTableViewCell.self)) as! SectionRecognitionTableViewCell
            cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionType
            return cell
        }
        
        if (section == 2) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionRecognitionTableViewCell.self)) as! SectionRecognitionTableViewCell
            cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionPoints + "\(SessionManager.shared.connectedUserPoint?.giftedPointsSum ?? 0)" + StringsLinker.AddRecognitionView.addRecognitionPointsLeft
            return cell
        }
        if (section == 3) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionRecognitionTableViewCell.self)) as! SectionRecognitionTableViewCell
            cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionUpload
            return cell
        }
        
        if (section == 4) {
            let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: SectionRecognitionTableViewCell.self)) as! SectionRecognitionTableViewCell
            cell.titleLabel.text = StringsLinker.AddRecognitionView.addRecognitionComment
            
            return cell
        }
        
        return nil
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 1 : return 121
        case 2 : return 80
        case 3 :
            if selectedImages.count > 0 {
                return 100
            } else {
                return 52
            }
        default : return 280
            
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 39
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return .leastNormalMagnitude
    }
}

extension AddRecognitionDetailsViewController: PresenterToViewAddRecognitionDetailsProtocol {
    func addRecognitionSucceeded() {
        self.hideHUD()
        self.view.window?.showToast(toastMessage: StringsLinker.AddRecognitionView.addRecognitionToast, duration: 1.1)
        self.navigationController?.popViewControllers(viewsToPop: 2)
    }
    
    func didRetrieveTypes(_ types: [RecognitionType]) {
        self.recognitionTypes = types
    }
    
    func showError() {
        self.hideHUD()
    }
}

extension AddRecognitionDetailsViewController: AddRecognitionDetailsDelegate{
    
    func didSelect(type: RecognitionType) {
        recognitionToAdd?.selectedType = type
    }
    
    func pointsDidChange(points: Int) {
        self.recognitionToAdd?.points = points
    }
    
    func commentDidChange(text: String) {
        self.recognitionToAdd?.comment = text
    }
    
    func isVisibleDidChange(status: Bool) {
        self.recognitionToAdd?.isVisible = status
    }
    
    func showPreviewDidChange(status: Bool) {
        isShowPreviewOn = status
        if status {
            continueBtn.setTitle(StringsLinker.GeneralButton.ContinueButton, for: .normal)
            
        } else {
            continueBtn.setTitle(StringsLinker.GeneralButton.ConfirmButton, for: .normal)
            
        }
    }
}

extension AddRecognitionDetailsViewController : UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imagePicker.dismiss(animated: true, completion: nil)
        guard let selectedImage = info[.originalImage] as? UIImage else {
            print("Image not found!")
            return
        }
        selectedImages.append(selectedImage)
        if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 3)) as? UploadPhotoTableViewCell {
            cell.images = selectedImages
            cell.collectionView.reloadData()
        }
        tableView.reloadData()
    }
}

extension AddRecognitionDetailsViewController: UploadPhotoCollectionViewDelegate {
    func didDeleteImage(at index: Int) {
        selectedImages.remove(at: index)
        if let cell = tableView.cellForRow(at: IndexPath(row: 0, section: 3)) as? UploadPhotoTableViewCell {
            cell.images = selectedImages
            cell.collectionView.reloadData()
        }
        tableView.reloadData()
    }
}
