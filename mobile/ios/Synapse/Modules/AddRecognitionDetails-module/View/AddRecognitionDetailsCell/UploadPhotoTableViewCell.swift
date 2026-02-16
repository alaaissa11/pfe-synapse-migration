//
//  UploadPhotoTableViewCell.swift
//  Synapse
//
//  Created by macbook on 19/5/2022.
//

import UIKit

protocol UploadPhotoCollectionViewDelegate {
    func didDeleteImage(at index: Int)
}

class UploadPhotoTableViewCell: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var uploadBtn: UIButton!
    var images = [UIImage]()
    var delegate : UploadPhotoCollectionViewDelegate?
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()
        uploadBtn.roundCorners(.allCorners, radius: 8)
    }
    
    func setupCollectionView() {
        collectionView.register(UINib(nibName: "UploadPhotoCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "UploadPhotoCollectionViewCell")
        collectionView.dataSource = self
    }
    @objc func deleteImage(_ sender: UIButton) {
        self.delegate?.didDeleteImage(at: sender.tag)
    }
    
}
extension UploadPhotoTableViewCell: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return images.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "UploadPhotoCollectionViewCell", for: indexPath) as! UploadPhotoCollectionViewCell
        cell.imageTitleLabel.text = "image \(indexPath.row + 1)"
        cell.deleteImageBtn.tag = indexPath.row
        cell.deleteImageBtn.addTarget(self, action: #selector(deleteImage(_:)), for: .touchUpInside)
        return cell
    }
    
    
}
