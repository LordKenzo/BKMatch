//
//  BKMatchApp.swift
//  BKMatch
//
//  Basketball Match Analysis App
//

import SwiftUI

@main
struct BKMatchApp: App {
    @StateObject private var matchViewModel = MatchViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(matchViewModel)
        }
    }
}
