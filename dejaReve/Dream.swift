//
//  Item.swift
//  dejaReve
//
//  Created by Verena Rath on 30.12.23.
//

import Foundation
import SwiftData

enum Mood: String, Codable, CaseIterable, Identifiable {
    case Sad
    case Happy
    case Neutral
    case Nightmare
    case Funny
    var id: Self { self }
    
    var localized: String {
            NSLocalizedString(self.rawValue, comment: "")
        }
}


@Model class Dream {
    let id = UUID()
    var timestamp: Date
    var title : String
    var descr: String
    var mood: Mood
    
    init(timestamp: Date, title: String, descr: String, mood: Mood) {
        self.timestamp = timestamp
        self.title = title
        self.descr = descr
        self.mood = mood
    }
}
