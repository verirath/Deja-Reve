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
        
        //        if !isUnlocked {
        //            VStack{
        //                Spacer()
        //                Text("Your dreams are sleeping right now!")
        //                    .multilineTextAlignment(.center)
        //                    .font(.system(size: 35, weight: .bold, design: .rounded))
        //                    .foregroundColor(.white)
        //                    .shadow(
        //                        color: Color.primary.opacity(0.3),
        //                        radius: 3,
        //                        x: 0,
        //                        y: 2)
        //
        //                Image(systemName: "powersleep")
        //                    .font(.system(size: 35, weight: .bold, design: .rounded))
        //                    .foregroundColor(.white)
        //                    .shadow(
        //                        color: Color.primary.opacity(0.3),
        //                        radius: 3,
        //                        x: 0,
        //                        y: 2)
        //
        //                Spacer()
        //
        //                Button {
        //                    authenticate()
        //                }
        //            label: {
        //                Text("Please unlock with FaceID")
        //                    .font(.system(size: 15, weight: .bold, design: .rounded))
        //                    .foregroundColor(.white)
        //
        //                Image(systemName: "faceid")
        //                    .font(.system(size: 20, weight: .bold, design: .rounded))
        //                    .foregroundColor(.white)
        //            }
        //            } .background(
        //                Image("Stars")
        //                    .resizable()
        //                    .scaledToFill()
        //                    .edgesIgnoringSafeArea(.all)
        //                    .opacity(0.8)
        //            )
        //        }else{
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
                    .ignoresSafeArea()
                    .opacity(0.8)
            )
            .scrollContentBackground(.hidden)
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
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "We need to unlock your data."
            
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authenticationError in
                
                if success {
                    isUnlocked = true
                } else {
                    // Text("an Error occured")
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
