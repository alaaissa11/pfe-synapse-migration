//
//  UploadPhotoCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 22/7/2022.
//

import UIKit

class UploadPhotoCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var imageTitleLabel: UILabel!
    @IBOutlet weak var deleteImageBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        mainView.roundCorners(.allCorners, radius: 5)
    }

}
