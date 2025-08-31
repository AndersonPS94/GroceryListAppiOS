//
//  Item.swift
//  Grocery List
//
//  Created by Anderson Pereira Dos Santos on 31/08/25.
//

import Foundation
import SwiftData

@Model
class Item {
    var title : String
    var isCompleted : Bool
    
    init(title: String, isCompleted: Bool) {
        self.title = title
        self.isCompleted = isCompleted
    }
}
