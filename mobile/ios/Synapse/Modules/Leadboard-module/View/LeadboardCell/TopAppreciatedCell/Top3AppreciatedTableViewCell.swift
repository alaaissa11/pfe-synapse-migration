//
//  Top3AppreciatedTableViewCell.swift
//  Synapse
//
//  Created by macbook on 13/6/2022.
//

import UIKit

class Top3AppreciatedTableViewCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    var topAppreciated = [TopAppreciated](){
        didSet {
            collectionView.reloadData()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()
    }
    
    
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "Top1CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "Top1CollectionViewCell")
        collectionView.register(UINib(nibName: "Top2CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "Top2CollectionViewCell")
        collectionView.register(UINib(nibName: "Top3CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "Top3CollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
}

extension Top3AppreciatedTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {
    
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if topAppreciated.count == 1{
            return 2
        }else if (topAppreciated.count>3) {
            return 3
        }else {
            return topAppreciated.count
        }    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if topAppreciated.count == 1 {
            switch indexPath.row {
            case 0:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Top2CollectionViewCell", for: indexPath) as! Top2CollectionViewCell
                cell.cardView.isHidden = true
                cell.avatarImage.isHidden = true
                cell.pointsLabel.isHidden = true
                cell.userLabel.isHidden = true
                cell.rangeImage.isHidden = true
                
                return cell
            default:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Top1CollectionViewCell", for: indexPath) as! Top1CollectionViewCell
                cell.topAppreciated = topAppreciated[0]
                
                return cell
                
            }
        } else {
            switch indexPath.row {
            case 0:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Top2CollectionViewCell", for: indexPath) as! Top2CollectionViewCell
                if topAppreciated.indices.contains(1) {
                    cell.topAppreciated = topAppreciated[1]
                }
                return cell
            case 1:
                let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Top1CollectionViewCell", for: indexPath) as! Top1CollectionViewCell
                cell.topAppreciated = topAppreciated[0]
                
                return cell
            default :   let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Top3CollectionViewCell", for: indexPath) as! Top3CollectionViewCell
                
                if topAppreciated.indices.contains(2) {
                    cell.topAppreciated = topAppreciated[2]
                }
                
                return cell
                
            }
        }
        
        
        
    }
    
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.width - 40) / 3
        
        switch  indexPath.row {
        case 0 :
            return CGSize(width: width  , height: 158)
            
        case 1 :
            return CGSize(width:width + 10 , height: 158)
            
        default :
            return CGSize(width:width - 10 , height: 158)
            
            
        }
    }
    
    
    
    
}
