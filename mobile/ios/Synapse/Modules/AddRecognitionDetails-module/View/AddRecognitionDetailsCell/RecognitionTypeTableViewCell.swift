//
//  RecognitionTypeTableViewCell.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

class RecognitionTypeTableViewCell: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    
    var delegate: AddRecognitionDetailsDelegate?
    
    var types = [RecognitionType](){
        didSet{
            collectionView.reloadData()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()    }

   
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: "RecognitionTypeCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "RecognitionTypeCollectionViewCell")
        collectionView.delegate = self
        collectionView.dataSource = self
    }
    
}

extension RecognitionTypeTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {

    
 
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return types.count
    }
  

    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "RecognitionTypeCollectionViewCell", for: indexPath) as! RecognitionTypeCollectionViewCell
        cell.type = types[indexPath.item]
        return cell
    
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) as? RecognitionTypeCollectionViewCell {
            cell.cardView.layer.borderColor = UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1).cgColor
            cell.cardView.layer.borderWidth = 1
            delegate?.didSelect(type: types[indexPath.item])
        }
    }

    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) as? RecognitionTypeCollectionViewCell {
            cell.cardView.layer.borderColor = UIColor.clear.cgColor
        }
    }
    

    func collectionView(_ collectionView: UICollectionView,
                          layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = collectionView.frame.width
        return CGSize( width: 90 , height: 90)
    }

    
    
    
}
