//
//  dejaReveApp.swift
//  dejaReve
//
//  Created by Verena Rath on 30.12.23.
//

import SwiftUI
import SwiftData

@main
struct dejaReveApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Dream.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    init(){
        configureGlobalAppearances()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}

private func configureGlobalAppearances() {
    
    let backgroundImage = UIImage(named: "Stars")?.resizableImage(withCapInsets: UIEdgeInsets.zero, resizingMode: .stretch)
    
    UILabel.appearance(whenContainedInInstancesOf: [UIDatePicker.self]).textColor = .white
    UILabel.appearance(whenContainedInInstancesOf: [UIPickerView.self]).textColor = .white
    UINavigationBar.appearance().setBackgroundImage(backgroundImage, for: .default)
    UINavigationBar.appearance().shadowImage = UIImage()
    UINavigationBar.appearance().isTranslucent = true
    
}

