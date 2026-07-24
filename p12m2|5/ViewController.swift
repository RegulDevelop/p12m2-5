//
//  ViewController.swift
//  p12m2|5
//
//  Created by Anton Tyurin on 24.07.2026.
//

import UIKit

class ViewController: UIViewController {
    
    private let settings = SettingItem.mockData()
    
    private lazy var tableView: UITableView = {
        $0.register(UITableViewCell.self, forCellReuseIdentifier: "usersCell")
        $0.dataSource = self
        return $0
    }(UITableView(frame: view.frame, style: .insetGrouped))

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(tableView)
        
    }

}

extension ViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        settings.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "usersCell", for: indexPath)
        
        var config = cell.defaultContentConfiguration()
        config.image = UIImage(systemName: settings[indexPath.row].icon)
        config.text = settings[indexPath.row].title
        
        cell.contentConfiguration = config
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        "USERS"
    }
    
}


