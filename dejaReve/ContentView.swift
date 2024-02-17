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
    
    @ObservedObject var userPreferences = UserPreferences()
    
    @State private var isUnlocked = false
    
    @Environment(\.modelContext) private var modelContext
    @Query private var dreams: [Dream]
    @State private var showingAddDream = false
    
    @State var isSheetPresented = false
    @State private var selectedDream: Dream?
    @State private var showingEditView = false
    
    var body: some View {
        
        if isUnlocked {
          
                VStack{
                    Spacer()
                    Text("Your dreams are sleeping right now!")
                        .multilineTextAlignment(.center)
                        .font(.system(size: 35, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(
                            color: Color.primary.opacity(0.3),
                            radius: 3,
                            x: 0,
                            y: 2)
                    
                    Image(systemName: "powersleep")
                        .font(.system(size: 35, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .shadow(
                            color: Color.primary.opacity(0.3),
                            radius: 3,
                            x: 0,
                            y: 2)
                    
                    Spacer()
                    
                    Button {
                        authenticate()
                    }
                label: {
                    Text("Please unlock with Face ID")
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Image(systemName: "faceid")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }
                } .background(
                    Image("Stars")
                        .resizable()
                        .scaledToFill()
                        .edgesIgnoringSafeArea(.all)
                        .opacity(0.8)
                )
        }else{
                NavigationView {
                    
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
                            .edgesIgnoringSafeArea(.all)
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
                        ToolbarItem(placement: .bottomBar){
                            HStack {
                                NavigationLink(destination: Settings()) {
                                              Text("Settings")
                                                  .foregroundColor(.white)
                                                  .padding()
                                                  .cornerRadius(10)
                                    Image(systemName: "gear")
                                        .foregroundColor(.white)
                                    .font(.system(size: 15))
                                          }
                                NavigationLink(destination: ContentView()) {
                                             Text("Main")
                                                 .foregroundColor(.white)
                                                 .padding()
                                                 .cornerRadius(10)
                                    Image(systemName: "house")
                                        .foregroundColor(.white)
                                    .font(.system(size: 15))
                                         }
                            }.listRowBackground(Color.clear)
                                .background(.ultraThinMaterial)
                                .mask {
                                    RoundedRectangle(cornerRadius: 20)
                                }
                        }
                
                        ToolbarItem{
                            NavigationLink(destination: AddDream()) {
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

    
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(dreams[index])
            }
        }
    }
    
    func authenticate() {
          // First, check if the user has enabled Face ID.
          let isFaceIDEnabled = UserDefaults.standard.bool(forKey: "isFaceIDEnabled")
          
          guard isFaceIDEnabled else {
              // If Face ID is not enabled, consider the item unlocked or handle as needed.
              // This could mean skipping Face ID authentication or falling back to a password.
              isUnlocked = true
              return
          }
          
          let context = LAContext()
          var error: NSError?
          
          if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
              let reason = "We need to unlock your data."
              
              context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authenticationError in
                  
                  DispatchQueue.main.async {
                      if success {
                          self.isUnlocked = true
                      } else {
                          // Handle authentication failure
                          print("Authentication failed: \(String(describing: authenticationError))")
                      }
                  }
              }
          } else {
              // This else block runs if the device does not support Face ID/Touch ID
              // or if biometrics are not enrolled. You might want to unlock or alert
              // the user depending on your app's functionality.
              DispatchQueue.main.async {
                  self.isUnlocked = true // or handle differently if needed.
                  print("ELSE")
              }
          }
      }
}

#Preview {
    ContentView()
        .modelContainer(for: Dream.self, inMemory: true)
}
