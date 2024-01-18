//
//  Item.swift
//  dejaReve
//
//  Created by Verena Rath on 30.12.23.
//

import Foundation
import SwiftData

@Model
final class Dream {
    let id = UUID()
    var timestamp: Date
    var title : String
    var descr: String
    var mood: String
    
    init(timestamp: Date, title: String, descr: String, mood:String) {
        self.timestamp = timestamp
        self.title = title
        self.descr = descr
        self.mood = mood
    }
}
