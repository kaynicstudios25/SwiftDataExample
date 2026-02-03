//
//  SwiftDataExampleApp.swift
//  SwiftDataExample
//
//  Created by Kaylyn Groom on 2/3/26.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataExampleApp: App {
    
    let container: ModelContainer = {
        let schema = Schema([Expense.self])
        let container = try! ModelContainer(for: schema, configurations: [])
        return container
    }()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
//        .modelContainer(for: Expense.self)
    }
}
