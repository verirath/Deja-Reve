//
//  UserDefaults.swift
//  dejaReve
//
//  Created by Verena Rath on 16.02.24.
//

import Foundation

class UserPreferences: ObservableObject {
    @Published var isFaceIDEnabled: Bool {
        didSet {
            UserDefaults.standard.set(isFaceIDEnabled, forKey: "isFaceIDEnabled")
        }
    }
    
    init() {
        self.isFaceIDEnabled = UserDefaults.standard.bool(forKey: "isFaceIDEnabled")
    }
}
