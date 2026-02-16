//
//  CommentViewController.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import UIKit



class CommentViewController: UIViewController {
    
    var presenter: ViewToPresenterCommentProtocol?
    
    
    @IBOutlet weak var commentsLabel: UILabel!
//    @IBOutlet weak var addImage: UIImageView!
    @IBOutlet weak var addBtn: UIButton!
    @IBOutlet weak var commentTextField: UITextView!
    @IBOutlet weak var tableView: UITableView!
    
    var userImage: UIImageView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    
    
    func setupUI(){
        commentTextField.delegate = self
        userImage?.imageFromUrl(urlString: SessionManager.shared.connectedUser?.photoProfile ?? "")
//        if let userImage = userImage {
//            commentTextField.withImageAvatarOnTheLeft(image: userImage)
//        }
//        addImage.image = Images.commentChatBubble
//        addBtn.isEnabled = false
//        commentTextField.placeholder = StringsLinker.RecognitionView.recognitionAddComment
        let placeholderText = StringsLinker.RecognitionView.recognitionAddComment
        let placeholderAttributes = [NSAttributedString.Key.foregroundColor: UIColor.lightGray]
        commentTextField.attributedText = NSAttributedString(string: placeholderText, attributes: placeholderAttributes)

        updateCommentsLabel()
        tableView.roundCorners([.topLeft, .topRight], radius: 20)
    }
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.commentTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.commentTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
    }
    @IBAction func addLikeAction(_ sender: Any) {
        addBtn.isEnabled = false
        guard let comment = commentTextField.text else {
            return
        }
        if !comment.isEmpty && comment !=  StringsLinker.RecognitionView.recognitionAddComment {
            self.showHud()
            presenter?.addComment(false,
                                  comment: comment,
                                  sender: SessionManager.shared.connectedUser?.userID ?? "",
                                  recognition: presenter?.idReconnaissance ?? "",
                                  isGoalComment: presenter?.isGoalComment ?? false
            )
        } else {
//            addImage.image = Images.commentChatBubble
            self.view.window?.showToast(toastMessage: "Vous n'avez rien saisir...", duration: 1.5)
            addBtn.isEnabled = true
            tableView.reloadData()
            
        }
    }
    
    @IBAction func commentAction(_ sender: Any) {
//        addImage.image = Images.chatBubble
        addBtn.isEnabled = true
    }
    
    func updateCommentsLabel(){
        if (presenter?.numberOfItems ?? 0 > 1){
            commentsLabel.text = String(presenter?.numberOfItems ?? 0) + " " + StringsLinker.RecognitionView.recognitionComments
        }else{
            commentsLabel.text = String(presenter?.numberOfItems ?? 0) + " " + StringsLinker.RecognitionView.recognitionComment
        }
    }
}

extension CommentViewController: UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return presenter?.numberOfItems ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.commentTableViewCell, for: indexPath) as! CommentTableViewCell
        cell.comment = presenter?.item(at: indexPath.row)
        
        return cell
        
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

extension CommentViewController: PresenterToViewCommentProtocol {
    func showLoading() {
        addBtn.isEnabled = true
        self.showHud()
    }
    
    func hideLoading() {
        addBtn.isEnabled = true
        self.hideHUD()
    }
    
    func reloadData() {
        addBtn.isEnabled = true
        tableView.reloadData()
    }
    
    func showError() {
        addBtn.isEnabled = true
        self.hideHUD()
    }
    
    func addCommentSucceeded() {
        self.hideHUD()
        if let isForGoal = presenter?.isGoalComment, isForGoal == false {
            let newItem = Comments(code: "", libelle: "", comment: commentTextField.text ?? "", date: "", writerId: "", nom: SessionManager.shared.connectedUser?.nom, prenom: SessionManager.shared.connectedUser?.prenom, pictureUrl: SessionManager.shared.connectedUser?.photoProfile)
            presenter?.items?.append(newItem)
        }
        
        commentTextField.text = ""
        tableView.reloadData()
        updateCommentsLabel()
        addBtn.isEnabled = true
    }
}

extension CommentViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.text = ""
        textView.textColor = .black
        textView.font = .applyFont(font: .geomaRegularDemo, size: 14)
    }
}
