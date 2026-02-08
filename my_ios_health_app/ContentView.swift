//
//  ContentView.swift
//  my_ios_health_app
//

import SwiftUI

struct ContentView: View {
    @StateObject private var healthStore = HealthDataStore()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            SummaryView(healthStore: healthStore)
                .tabItem {
                    Label("Summary", systemImage: "heart.text.square.fill")
                }
                .tag(0)
            
            SharingView()
                .tabItem {
                    Label("Sharing", systemImage: "person.2.fill")
                }
                .tag(1)
            
            BrowseView(healthStore: healthStore)
                .tabItem {
                    Label("Browse", systemImage: "square.grid.2x2.fill")
                }
                .tag(2)
        }
        .tint(.red)
    }
}

#Preview {
    ContentView()
}
