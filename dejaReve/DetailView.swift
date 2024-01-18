//
//  DetailView.swift
//  dejaReve
//
//  Created by Verena Rath on 18.01.24.
//

import SwiftUI

struct DetailView: View {
    
    @Bindable var dream: Dream
    
    var body: some View {
        NavigationView{
            Text(dream.title)
        } .toolbar{
            ToolbarItem{
                NavigationLink(destination: EditDream(dream: dream)) {
                    Image(systemName: "pencil")
                }
            }
        }
    }
}
//
//#Preview {
//    DetailView()
//}
