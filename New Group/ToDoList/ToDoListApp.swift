//
//  ToDoListApp.swift
//  ToDoList
//
//  Created by Mert can Ildem on 29.10.2025.
//

internal import SwiftUI

/*
 MVVM Architecture
 
 Model - Data point
 View - UI
 ViewModel - manages Models for View 
 
 */


@main
struct ToDoListApp: App {
    
    @StateObject var listViewModel: ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ListView()
            }
            .environmentObject(listViewModel)
            .navigationViewStyle(StackNavigationViewStyle())
        }
    }
}
