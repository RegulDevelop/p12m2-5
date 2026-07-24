//
//  GroupsViewController.swift
//  p12m2|5
//
//  Created by Anton Tyurin on 24.07.2026.
//

import UIKit

class GroupsViewController: UIViewController {
    
    private let users = SettingItem.mockDataUsers()
    private let groups = SettingItem.mockDataGroups()
    
    private lazy var taleView: UITableView = {
        $0.register(UITableViewCell.self, forCellReuseIdentifier: "groupCell")
        $0.dataSource = self
        return $0
    }(UITableView(frame: view.frame, style: .insetGrouped))

    override func viewDidLoad() {
        super.viewDidLoad()

        view.addSubview(taleView)
        
    }

}

extension GroupsViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0: return users.count
        case 1: return groups.count
        default: return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "groupCell", for: indexPath)
        
        var config = cell.defaultContentConfiguration()
        
        let item: SettingItem

        switch indexPath.section {
        case 0: item = users[indexPath.row]
        case 1: item = groups[indexPath.row]
        default: fatalError("Unknown section")
        }

        config.image = UIImage(systemName: item.icon)
        config.text = item.title
        config.secondaryText = item.sub
        
        cell.contentConfiguration = config
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0: return "USERS"
        case 1: return "GROUPS"
        default: return nil
        }
    }
    
    func tableView(_ tableView: UITableView, titleForFooterInSection section: Int) -> String? {
            if section == 0 {
                return "Спасибо за урок!"
            }
            return nil
    }
    
}
