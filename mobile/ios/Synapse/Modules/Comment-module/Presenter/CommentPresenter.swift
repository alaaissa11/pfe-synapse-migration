//
//  CommentPresenter.swift
//  Synapse
//
//  Created by macbook on 20/6/2022.
//

import Foundation

class CommentPresenter: ViewToPresenterCommentProtocol {
    
    var isGoalComment = false

    var view: PresenterToViewCommentProtocol?
    
    var interactor: PresenterToInteractorCommentProtocol?
    
    var router: PresenterToRouterCommentProtocol?
    
    func viewDidLoad() {
        view?.showLoading()
        view?.addCommentSucceeded()
    }
    
    var items: [Comments]?
    
    var numberOfItems: Int {
        items?.count ?? 0
    }
    
    func item(at index: Int) -> Comments? {
        items?[index]
    }
    
    func appendComment(_ comment: Comments) {
        items?.append(comment)
    }
    
    func addComment(_ isLike: Bool,
                    comment: String,
                    sender: String,
                    recognition: String,
                    isGoalComment : Bool) {
        
        interactor?.addComment(isLike: isLike,
                               comment: comment,
                               sender: sender,
                               recognition: recognition,
                               isGoalComment: isGoalComment)
    }
    var idReconnaissance: String = ""
    
}

extension CommentPresenter: InteractorToPresenterCommentProtocol {
    
    func addCommentSucceeded(for goal : Goal?) {
        if let theGoal = goal {
            self.items = theGoal.listComment?.map{Comments(code: "", libelle: "", comment: $0.description, date: $0.date, writerId: "", nom: "", prenom: $0.userName, pictureUrl: $0.pic)}
        }
        view?.addCommentSucceeded()
    }
    
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
}
