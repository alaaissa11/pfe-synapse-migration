//
//  NotificationTableViewCell.swift
//  Synapse
//
//  Created by macbook on 12/5/2022.
//

import UIKit

class NotificationTableViewCell: UITableViewCell {
    
    var notification = [Notification](){
        didSet {
            collectionView.reloadData()
        }
    }
    
    var comments = [GoalComment](){
        didSet {
            collectionView.reloadData()
        }
    }
    
    var isCommentSection = false

    @IBOutlet weak var collectionView: UICollectionView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()    }

   
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "NotificationCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "NotificationCollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
}

extension NotificationTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        let nbElements = isCommentSection ? comments.count : notification.count
        return nbElements > 5 ? 5 : nbElements
    }
      
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "NotificationCollectionViewCell", for: indexPath) as! NotificationCollectionViewCell
        if !isCommentSection {
            cell.notification = notification[indexPath.row]
        }else{
            cell.comment = comments[indexPath.row]
        }
        return cell
    
    }
    

    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 211, height: 96)
    }

    
    
    
}
