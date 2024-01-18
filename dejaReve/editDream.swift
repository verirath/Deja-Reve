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
            Form{
                Text("Edit your Dream")
                TextField("Title", text: $dream.title)
            }
        }
    }
}

//#Preview {
//    EditDream(dream: Dream(timestamp: Date(), title: "Test", descr: "Description", mood: "Sad"))
//}
