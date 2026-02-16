//
//  SkillTableViewCell.swift
//  Synapse
//
//  Created by macbook on 21/6/2022.
//

import UIKit

class SkillTableViewCell: UITableViewCell {
    
    var delegate: SetGoalDelegate?
    var skill = [Skill](){
        didSet {
            collectionView.reloadData()
        }
    }
    var selectedSkill: Skill?{
        didSet{
            collectionView.reloadData()
        }
    }
    
    @IBOutlet weak var titleSectionLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()
        titleSectionLabel.text = StringsLinker.SetGoal.setGoalSkill
    }
    
    func setupCollectionView(){
        collectionView.register(UINib(nibName: Cells.skillCollectionViewCell, bundle: nil), forCellWithReuseIdentifier: Cells.skillCollectionViewCell)
        collectionView.delegate = self
        collectionView.dataSource = self
    }
}

extension SkillTableViewCell: UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout  {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return skill.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Cells.skillCollectionViewCell, for: indexPath) as! SkillCollectionViewCell
        cell.skill = skill[indexPath.row]
        cell.isSelectedSkill = skill[indexPath.row].id == selectedSkill?.id
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView.cellForItem(at: indexPath) is SkillCollectionViewCell {
            delegate?.didSelectSkills(skill: skill[indexPath.item], select: true)
            selectedSkill =  skill[indexPath.item]
        }
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize( width: 90 , height: 90)
    }
    
}


