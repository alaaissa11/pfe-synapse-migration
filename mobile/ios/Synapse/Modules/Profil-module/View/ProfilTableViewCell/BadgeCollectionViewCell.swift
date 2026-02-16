//
//  BadgeCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 17/5/2022.
//

import UIKit

class BadgeCollectionViewCell: UICollectionViewCell {
    
    var badge: Badge?{
        didSet{
            imageView.imageFromUrl(urlString: badge?.icon ?? "")
        }
    }

   
    @IBOutlet weak var imageView: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    

}
