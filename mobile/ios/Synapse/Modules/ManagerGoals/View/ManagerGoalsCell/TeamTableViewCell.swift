//
//  TeamTableViewCell.swift
//  Synapse
//
//  Created by macbook on 25/5/2022.
//

import UIKit

class TeamTableViewCell: UITableViewCell {

    @IBOutlet weak var btn: UIButton!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var functionLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    
    var goals = [Goal](){
        didSet{
            
        }
    }
    var goal : Goal! {
            didSet {
                userNameLabel.text = "\(goal.userRec?.prenom ?? "") \(goal.userRec?.nom ?? "")"
                functionLabel.text = goal.userRec?.function ?? ""
            }
        }
   
    
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        cardView.roundCorners(.allCorners, radius: 10)
        cardView.dropShadow(color: UIColor.shadowGrayColor)    }


    
}
