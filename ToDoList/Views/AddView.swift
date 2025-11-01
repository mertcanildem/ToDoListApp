//
//  AddView.swift
//  ToDoList
//
//  Created by Mert can Ildem on 29.10.2025.
//

internal import SwiftUI

struct AddView: View {
    
    @Environment(\.presentationMode)var presentationMode
    @EnvironmentObject var listViewModel: ListViewModel
    @State var textFieldText: String = ""
    
    @State var alertTitle: String = ""
    @State var showAlert: Bool = false
    
    var body: some View {
        ScrollView {
            VStack {
                TextField("Type something here...", text: $textFieldText)
                    .padding(.horizontal)
                    .frame(height: 55)
                    .background(Color(#colorLiteral(red: 0.7540688515, green: 0.7540867925, blue: 0.7540771365, alpha: 1)).opacity(0.5))
                    .cornerRadius(10)
                
                Button (action: saveButtonPressed, label: {
                    Text("Save".uppercased())
                        .font(.headline)
                        .foregroundColor(Color.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .cornerRadius(10)
                    
                })
                

            }
            .padding(14)
        }
        .navigationTitle("Add an item ✏")
        .alert(isPresented: $showAlert, content: getAlert)
            
    }
    
    func saveButtonPressed() {
        if isTextAppropriate() {
            listViewModel.AddItem(title: textFieldText)
            presentationMode.wrappedValue.dismiss()
        }
        
    }
    
    func isTextAppropriate() -> Bool{
        if textFieldText.count < 3 {
            alertTitle = "Your new todo item must be at least 3 characters long!!! 😰"
            showAlert.toggle()
            return false
        }
        return true
    }
    
    func getAlert() -> Alert {
        return Alert(title: Text(alertTitle))
    }
}

#Preview {
    NavigationView {
        AddView()
    }
//    .preferredColorScheme(.light)
    .environmentObject(ListViewModel())
}
