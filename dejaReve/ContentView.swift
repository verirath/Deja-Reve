//
//  ContentView.swift
//  dejaReve
//
//  Created by Verena Rath on 30.12.23.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var dreams: [Dream]
    @State private var showingAddDream = false
    
    @State var isSheetPresented = false
    @State private var selectedDream: Dream?
    @State private var showingEditView = false
    
    var body: some View {
        NavigationView{
            List{
                ForEach(dreams){ dreams in
                    
                    NavigationLink(destination: DetailView(dream: dreams)){
                        
                        VStack(alignment: .leading){
                            Text(dreams.title)
                        }
                    }
                }.onDelete(perform: deleteItems)
            }
            .background(Color.black.opacity(0.1))
            .navigationBarTitle("My Dreams")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack{
                        Text("My Dreams")
                            .font(.system(size: 25, weight: .regular, design: .rounded))
                            .foregroundColor(.teal)
                        Image(systemName: "moon.stars.fill")
                            .foregroundColor(.teal)
                        Spacer()
                        
                    }
                }
            }
            .toolbar{
                ToolbarItem{
                    NavigationLink(destination: AddDream(onSaveDream: {dream in addItem(dream)})) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    private func addItem(_ dream: Dream) {
        withAnimation {
            modelContext.insert(dream)
        }
    }
    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(dreams[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Dream.self, inMemory: true)
}
