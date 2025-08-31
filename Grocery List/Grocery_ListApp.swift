//
//  Grocery_ListApp.swift
//  Grocery List
//
//  Created by Anderson Pereira Dos Santos on 31/08/25.
//

import SwiftUI
import SwiftData

@main
struct Grocery_ListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Item.self)
        }
    }
}
