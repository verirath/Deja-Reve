//
//  DetailView.swift
//  dejaReve
//
//  Created by Verena Rath on 18.01.24.
//

import SwiftUI

struct DetailView: View {
    
    @Bindable var dream: Dream
    
    @State var editing = false
    
    var body: some View {
        NavigationView{
            if(editing) {
                VStack{
                    Form{
                        TextField("Title", text: $dream.title)
                        DatePicker(selection: $dream.timestamp, displayedComponents: .date) {
                            Text("Dream Date")
                        }
                        TextField("Description:", text: $dream.descr)
                        Picker("Mood", selection: $dream.mood ) {
                        ForEach(Mood.allCases) { mood in
                            Text(mood.rawValue.capitalized)
                        }
                    }
                    }
                }
            } else {
                VStack {
                    Text(dream.title)
                }
            }
            
        } .toolbar{
            ToolbarItem{
                Button(action: {
                    editing = !editing
                }, label: {
                    if editing {
                        Image(systemName: "checkmark")
                    } else {
                        Image(systemName: "pencil")
                    }
                    
                })
            }
        }
    }
}
//
//#Preview {
//    DetailView()
//}
