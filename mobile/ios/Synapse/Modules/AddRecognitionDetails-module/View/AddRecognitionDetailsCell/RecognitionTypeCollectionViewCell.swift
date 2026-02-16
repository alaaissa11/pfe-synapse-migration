//
//  RecognitionTypeCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 30/5/2022.
//

import UIKit

class RecognitionTypeCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var imageView: UIImageView!
    var type: RecognitionType?{
        didSet{
            imageView.imageFromUrl(urlString: type?.url ?? "")
            nameLabel.text = type?.libelle ?? ""
         
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        cardView.roundCorners(.allCorners, radius: 30)
        cardView.dropShadow(color: UIColor.shadowGrayColor)

    }

}
