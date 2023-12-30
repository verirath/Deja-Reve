//
//  Item.swift
//  dejaReve
//
//  Created by Verena Rath on 30.12.23.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
