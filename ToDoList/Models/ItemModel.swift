//
//  ItemModels.swift
//  ToDoList
//
//  Created by Mert can Ildem on 29.10.2025.
//

import Foundation


//Immutable Struct since variables are only declared as let.
struct ItemModel: Identifiable, Codable {
    let id: String
    let title: String
    let isCompleted: Bool
    
    init(id: String = UUID().uuidString, title: String, isCompleted: Bool) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }
    
    func updateCompletion() -> ItemModel {
        return ItemModel(id: id, title: title, isCompleted: !isCompleted)
    }
}


