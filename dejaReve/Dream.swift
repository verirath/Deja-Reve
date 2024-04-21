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
    case Weird
    var id: Self { self }
    
    var localized: String {
            NSLocalizedString(self.rawValue, comment: "")
        }
}

enum Connection: String, Codable, CaseIterable, Identifiable{
    case None
    case Friends
    case Family
    case Work
    case University
    case Past
    case Future
    var id: Self {self}
    var localized: String{
        NSLocalizedString(self.rawValue, comment: "")
    }
}

@Model class Dream {
    let id = UUID()
    var timestamp: Date
    var title : String
    var descr: String
    var mood: Mood
    var connection: Connection? = Connection.None
    var comments: String = ""
    
    init(timestamp: Date, title: String, descr: String, mood: Mood, connection: Connection = .None, comments: String = "") {
        self.timestamp = timestamp
        self.title = title
        self.descr = descr
        self.mood = mood
        self.connection = connection
        self.comments = comments
    }
}
