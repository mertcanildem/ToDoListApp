//
//  ListRowView.swift
//  ToDoList
//
//  Created by Mert can Ildem on 29.10.2025.
//

internal import SwiftUI

struct ListRowView: View {
    
    let item: ItemModel
    
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundColor(item.isCompleted ? Color.green : Color.red)
            Text(item.title)
            Spacer()
        }
    }
}

#Preview {
    var item1 = ItemModel(title: "First item", isCompleted: true)
    var item2 = ItemModel(title: "Second item", isCompleted: false)
    
    
    ListRowView(item: item1)
    ListRowView(item: item2)
}
