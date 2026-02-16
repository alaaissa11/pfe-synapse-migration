//
//  RecentlyRecognizedTableViewCell.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit

class RecentlyRecognizedTableViewCell: UITableViewCell {

    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    
    var recentlyRecognized = [User](){
        didSet{
            collectionView.reloadData()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()    }

   
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "RecentlyRecognizedCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "RecentlyRecognizedCollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
}

extension RecentlyRecognizedTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {

    
 
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return recentlyRecognized.count
    }
  

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RecentlyRecognizedCollectionViewCell", for: indexPath) as! RecentlyRecognizedCollectionViewCell
        cell.user = recentlyRecognized[indexPath.row]
        return cell
    
    }
    

    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize( width: 90 , height: 111)
    }

    
    
    
}
