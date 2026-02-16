//
//  RecentlyRecognizedCollectionViewCell.swift
//  Synapse
//
//  Created by macbook on 18/5/2022.
//

import UIKit

class RecentlyRecognizedCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var imageView: UIImageView!
    
    private var task: URLSessionDataTask?
     override func prepareForReuse() {
         super.prepareForReuse()
         task?.cancel()
         task = nil
         imageView.image = nil
         label.text = nil
     }
    
    var user: User?{
        didSet{
            label.text = "\(user?.prenom ?? "") \(user?.nom ?? "")"
            if user?.photoProfile != ""{
            imageView.imageFromUrl(urlString: user?.photoProfile ?? "")
            }else{
                imageView.image = UIImage(named: "defaultUser")
            }
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }

    
    func setupUI(){
        imageView.roundCorners(.allCorners, radius: 6)
        imageView.layer.borderWidth = 2
        imageView.layer.borderColor = UIColor(red: 2.0 / 255.0, green: 178.0 / 255.0, blue: 178.0 / 255.0, alpha: 1).cgColor
    }
}
