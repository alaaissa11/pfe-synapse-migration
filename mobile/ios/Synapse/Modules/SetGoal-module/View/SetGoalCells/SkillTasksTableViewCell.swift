//
//  SkillTasksTableViewCell.swift
//  Synapse
//
//  Created by macbook on 23/6/2022.
//

import UIKit

protocol SkillTasksTableViewCellDelegate{
    func didSelect(task: Task?)
}

class SkillTasksTableViewCell: UITableViewCell {
    
    var delegate: SetGoalDelegate?
    
    var tasks = [Task](){
        didSet{
            tableView.reloadData()
        }
    }
    var selectedTasks = [Task](){
        didSet{
            tableView.reloadData()
            delegate?.didSelectTask(tasks: selectedTasks)
        }
    }
    
    @IBOutlet weak var titleSectionLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    override func awakeFromNib() {
        super.awakeFromNib()
        setupTableView()
        selectionStyle = .none
        titleSectionLabel.text = StringsLinker.SetGoal.setGoalSkill
        
    }
    
    func setupTableView(){
        tableView.register(UINib(nibName: Cells.addTasksTableViewCell, bundle: nil), forCellReuseIdentifier: Cells.addTasksTableViewCell)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
    }
    
}


extension SkillTasksTableViewCell: UITableViewDelegate , UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Cells.addTasksTableViewCell, for: indexPath) as! AddTasksTableViewCell
        cell.task = tasks[indexPath.row]
        cell.delegate = self
        cell.isSelectedTask = selectedTasks.contains(where: {$0.id == tasks[indexPath.row].id})
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        
        return .leastNormalMagnitude
    }
}

extension SkillTasksTableViewCell: SkillTasksTableViewCellDelegate{
    
    func didSelect(task: Task?) {
        guard let task = task else {
            return
        }
        if let index = selectedTasks.firstIndex(where: { $0.id == task.id}){
            selectedTasks.remove(at: index)
        } else  {
            selectedTasks.append(task)
        }
    }
    
}
