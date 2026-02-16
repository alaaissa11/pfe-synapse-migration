//
//  ObjectifTableViewCell.swift
//  Synapse
//
//  Created by macbook on 12/5/2022.
//

import UIKit

class ObjectifTableViewCell: UITableViewCell {
    
    var goal = [Goal](){
        didSet {
            collectionView.reloadData()
        }
    }

    @IBOutlet weak var collectionView: UICollectionView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()    }

   
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "ObjectifCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ObjectifCollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
}

extension ObjectifTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {

    
 
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if goal.count > 5{
            return 5
        } else{
            return goal.count
        }
    }
  

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ObjectifCollectionViewCell", for: indexPath) as! ObjectifCollectionViewCell
        cell.goal = goal[indexPath.row]

        return cell
    
    }
    

    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width
        return CGSize( width: width , height: 153)
    }

    
    
    
}
