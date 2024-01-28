//
//  editDream.swift
//  dejaReve
//
//  Created by Verena Rath on 18.01.24.
//

import SwiftUI

struct EditDream: View {
    
    @Bindable var dream: Dream
    
    
    var body: some View {
        VStack{
            Text("Edit your Dream")
            Form{
                TextField("Title", text: $dream.title)
                DatePicker(selection: $dream.timestamp, displayedComponents: .date) {
                    Text("Dream Date")
                }
                TextField("Description:", text: $dream.descr)
//                Menu{
//                    Button("Sad", action: {$dream.mood = "Sad"})
//                    Button("Happy", action: {$dream.mood = "Happy"})
//                    Button("Neutral", action: {$dream.mood = "Neutral"})
//                    Button("Nightmare", action: {$dream.mood = "Nightmare"})
//                }label: {
//                    Text($dream.mood)
//                }
            }
        }
    }
}

//#Preview {
//    EditDream(dream: Dream(timestamp: Date(), title: "Test", descr: "Description", mood: "Sad"))
//}
