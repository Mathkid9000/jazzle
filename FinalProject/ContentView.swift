//
//  Final Project
//  Liam Christensen
//
//  12/7/25
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            GameView()
                .tabItem {
                    Label("Game", systemImage: "star.fill")
                }
            
            SongViewer()
                .tabItem {
                    Label("Listen", systemImage: "ear.fill")
                }
            
            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "gearshape.fill")
                }
        }
    }
}

#Preview {
    ContentView()
}
