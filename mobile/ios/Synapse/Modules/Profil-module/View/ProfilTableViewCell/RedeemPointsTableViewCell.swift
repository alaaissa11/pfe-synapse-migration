//
//  RedeemPointsTableViewCell.swift
//  Synapse
//
//  Created by macbook on 17/5/2022.
//

import UIKit

class RedeemPointsTableViewCell: UITableViewCell {

    @IBOutlet weak var giftshopLabel: UILabel!
    @IBOutlet weak var giftShopBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        giftshopLabel.text = StringsLinker.MoreView.giftShop
        giftShopBtn.setTitle(StringsLinker.ProfilView.profilBtn, for: .normal)
        giftShopBtn.roundCorners(.allCorners, radius: 7)
        if #unavailable(iOS 15.0) {
            let image = UIImage(named: "Icon ionic-ios-gift")
            giftShopBtn.setImage(UIImage(named: "Icon ionic-ios-gift"), for: .normal)
            giftShopBtn.contentHorizontalAlignment = .center
            giftShopBtn.titleLabel?.textColor = UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1)
        let imageSize = giftShopBtn.imageView!.frame.size
        let titleSize = giftShopBtn.titleLabel!.frame.size
            let totalHeight = imageSize.height + titleSize.height + 6.0
            giftShopBtn.imageEdgeInsets = UIEdgeInsets(
                    top: -(totalHeight - imageSize.height),
                    left: 0,
                    bottom: 0,
                    right: -titleSize.width
                )

            giftShopBtn.titleEdgeInsets = UIEdgeInsets(
                    top: 0,
                    left: -imageSize.width,
                    bottom: -(totalHeight - titleSize.height),
                    right: 0
                )
              }else{
                  var config = UIButton.Configuration.filled()
                  config.image = UIImage(named: "Icon ionic-ios-gift")?.withRenderingMode(UIImage.RenderingMode.alwaysTemplate)
                  config.imageColorTransformer = UIConfigurationColorTransformer {
                         _ in
                            return UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1)
                      }
                  config.baseForegroundColor = UIColor(red:19/255, green:93/255, blue:223/255, alpha: 1)
                  config.baseBackgroundColor = UIColor(red:255/255, green:225/255, blue:106/255, alpha: 1)
                  config.imagePadding = 10
                  config.imagePlacement = .top
                  config.preferredSymbolConfigurationForImage
                    = UIImage.SymbolConfiguration(scale: .medium)
                  giftShopBtn.configuration = config
              }

    }

    
}
