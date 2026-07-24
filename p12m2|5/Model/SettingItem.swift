//
//  SettingItem.swift
//  p12m2|5
//
//  Created by Anton Tyurin on 24.07.2026.
//

import Foundation

struct SettingItem {
    let icon: String
    let title: String
    let sub: String?
    
    static func mockData() -> [SettingItem] {
        [
            SettingItem(icon: "person.circle", title: "User 1", sub: nil),
            SettingItem(icon: "person.circle", title: "User 2", sub: nil),
            SettingItem(icon: "person.circle", title: "User 3", sub: nil),
            SettingItem(icon: "person.circle", title: "User 4", sub: nil),
            SettingItem(icon: "person.circle", title: "User 5", sub: nil),
            SettingItem(icon: "person.circle", title: "User 6", sub: nil),
            SettingItem(icon: "person.circle", title: "User 7", sub: nil),
            SettingItem(icon: "person.circle", title: "User 8", sub: nil),
        ]
    }
    
    static func mockDataUsers() -> [SettingItem] {
        [
            SettingItem(icon: "person.crop.circle", title: "User 1", sub: nil),
            SettingItem(icon: "person.crop.circle", title: "User 2", sub: nil),
            SettingItem(icon: "person.crop.circle", title: "User 3", sub: nil),
            SettingItem(icon: "person.crop.circle", title: "User 4", sub: nil),
        ]
    }
    
    static func mockDataGroups() -> [SettingItem] {
        [
            SettingItem(icon: "folder.fill.badge.person.crop", title: "Group 1", sub: "some Text"),
            SettingItem(icon: "folder.fill.badge.person.crop", title: "Group 2", sub: "some Text"),
            SettingItem(icon: "folder.fill.badge.person.crop", title: "Group 3", sub: "some Text"),
            SettingItem(icon: "folder.fill.badge.person.crop", title: "Group 4", sub: "some Text"),
        ]
    }
}
