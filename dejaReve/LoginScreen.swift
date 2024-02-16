//
//  LoginScreen.swift
//  dejaReve
//
//  Created by Verena Rath on 16.02.24.
//

import SwiftUI

struct LoginScreen: View {
    var body: some View {
        VStack(spacing: 28) {
            InfoText().padding(.top, 44)
        }
        .padding()
    }
}

struct InfoText: View {
    var body: some View {
        Text("Enter your login and password")
            .font(.system(size: 16, weight: .light))
            .foregroundColor(.primary)
    }
}

#Preview {
    LoginScreen()
}
