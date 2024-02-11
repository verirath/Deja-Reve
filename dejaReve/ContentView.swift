//
//  ContentView.swift
//  dejaReve
//
//  Created by Verena Rath on 30.12.23.
//

import SwiftUI
import SwiftData
import LocalAuthentication

struct ContentView: View {
    
    @State private var isUnlocked = false
    
    @Environment(\.modelContext) private var modelContext
    @Query private var dreams: [Dream]
    @State private var showingAddDream = false
    
    @State var isSheetPresented = false
    @State private var selectedDream: Dream?
    @State private var showingEditView = false
    
    var body: some View {
        
        if !isUnlocked {
            VStack{
                Text("Locked")
            }.onAppear(perform: authenticate)
        }else{
            NavigationView{
                List{
                    ForEach(dreams){ dream in
                        NavigationLink(destination: DetailView(dream: dream)){
                            VStack(alignment: .leading){
                                Text(dream.title)
                            }
                        }
                    }.onDelete(perform: deleteItems)
                }
                .background(
                    Image("Stars")
                        .resizable()
                        .scaledToFill()
                        .edgesIgnoringSafeArea(.all)
                        .opacity(0.8)
                )
                
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        HStack{
                            Text("My Dreams")
                                .font(.system(size: 35, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .padding(.top)
                                .shadow(
                                    color: Color.primary.opacity(0.3),
                                    radius: 3,
                                    x: 0,
                                    y: 2)
                            Image(systemName: "moon.stars.fill")
                                .foregroundColor(.white)
                            Spacer()
                            
                        }
                    }
                }
                .toolbar{
                    ToolbarItem{
                        NavigationLink(destination: AddDream(onSaveDream: {dream in addItem(dream)})) {
                            Image(systemName: "plus")
                                .foregroundColor(.white)
                                .font(.system(size: 25))
                                .padding(.top)
                        }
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
    func authenticate() {
        let context = LAContext()
        var error: NSError?

        // check whether biometric authentication is possible
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            // it's possible, so go ahead and use it
            let reason = "We need to unlock your data."

            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authenticationError in
                // authentication has now completed
                if success {
                    isUnlocked = true
                } else {
                    // there was a problem
                }
            }
        } else {
            // no biometrics
        }
    }
}



#Preview {
    ContentView()
        .modelContainer(for: Dream.self, inMemory: true)
}
