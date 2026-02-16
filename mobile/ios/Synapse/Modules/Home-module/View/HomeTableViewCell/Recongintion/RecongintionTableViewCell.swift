//
//  RecongintionTableViewCell.swift
//  Synapse
//
//  Created by macbook on 13/5/2022.
//

import UIKit

class RecongintionTableViewCell: UITableViewCell {
    
    var reconnaissance = [Reconnaissance](){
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
        collectionView.register(UINib(nibName: "RecongintionCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "RecongintionCollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
}

extension RecongintionTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {

    
 
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        if reconnaissance.count > 5{
            return 5
        } else{
            return reconnaissance.count
        }
    }
  

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RecongintionCollectionViewCell", for: indexPath) as! RecongintionCollectionViewCell
        
        cell.reconnaissance = reconnaissance[indexPath.row]

        return cell
    
    }
    

    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width

        return CGSize(width:width , height: 127)
    }

    
    
    
}
