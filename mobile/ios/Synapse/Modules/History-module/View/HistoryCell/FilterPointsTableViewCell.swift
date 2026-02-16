//
//  FilterPointsTableViewCell.swift
//  Synapse
//
//  Created by macbook on 7/6/2022.
//

import UIKit



class FilterPointsTableViewCell: UITableViewCell {

    @IBOutlet weak var typeBtn: UIButton!
    @IBOutlet weak var periodBtn: UIButton!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        let attributedText = NSAttributedString(string: StringsLinker.HistoryView.historyPeriod, attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
        let attributedText2 = NSAttributedString(string: "Type", attributes: [NSAttributedString.Key.font: UIFont.applyFont(font: .geomaRegularDemo, size: 14)])
        periodBtn.setAttributedTitle(attributedText, for: .normal)
        typeBtn.setAttributedTitle(attributedText2, for: .normal)
        typeBtn.roundCorners(.allCorners, radius: 4)
        periodBtn.roundCorners(.allCorners, radius: 4)
        if #unavailable(iOS 15.0) {
            periodBtn.setImage(UIImage(systemName: "chevron.down"), for: .normal)
            periodBtn.titleLabel?.textColor = UIColor.black
            periodBtn.contentHorizontalAlignment = .left
            periodBtn.semanticContentAttribute = .forceRightToLeft
            periodBtn.backgroundColor = UIColor.white
            periodBtn.translatesAutoresizingMaskIntoConstraints = false
            typeBtn.setImage(UIImage(systemName: "chevron.down"), for: .normal)
            typeBtn.titleLabel?.textColor = UIColor.black
            typeBtn.contentHorizontalAlignment = .left
            typeBtn.semanticContentAttribute = .forceRightToLeft
            typeBtn.backgroundColor = UIColor.white
            typeBtn.translatesAutoresizingMaskIntoConstraints = false
            }else {
                var config = UIButton.Configuration.filled()
                config.image = UIImage(systemName: "chevron.down")?.withRenderingMode(UIImage.RenderingMode.alwaysTemplate)
                config.imageColorTransformer = UIConfigurationColorTransformer {
                       _ in
                          return UIColor(red:2/255, green:178/255, blue:178/255, alpha: 1)
                    }
                config.baseForegroundColor = UIColor.black
                config.baseBackgroundColor = UIColor.white
                config.imagePadding = 5
                config.imagePlacement = .trailing
                config.preferredSymbolConfigurationForImage
                  = UIImage.SymbolConfiguration(scale: .medium)
                periodBtn.configuration = config
                typeBtn.configuration = config

            }
    }

 
    
}
