//
//  Settings.swift
//  dejaReve
//
//  Created by Verena Rath on 16.02.24.
//

import SwiftUI
import LocalAuthentication

struct Settings: View {
            @ObservedObject var userPreferences = UserPreferences()
                
                var body: some View {
                   
                        Form {
                            Toggle(isOn: $userPreferences.isFaceIDEnabled) {
                                Text("Enable Face ID")
                            }
                        }.navigationBarTitle("Settings")
                }
}

#Preview {
    Settings()
}
