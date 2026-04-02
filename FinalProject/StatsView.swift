//
//  StatsView.swift
//  FinalProject
//
//  Created by Mac User on 12/7/25.
//

import Foundation
import SwiftUI

struct StatsView: View {
    private static var _instance: StatsView?
    
    init() {
        StatsView._instance = self
    }
    
    public static func updateStats(wonGame: Bool) {
        if (wonGame) { StatsView.timesWon += 1 }
        else { StatsView.timesLost += 1 }
        StatsView._instance!.reload.toggle()
        print(wonGame, StatsView.timesLost)
   }
    
    public static var timesWon: Int = 0
    public static var timesLost: Int = 0
    @State var reload = false
    
    var body: some View {
        VStack {
            let _ = print(reload, StatsView.timesLost)
            Text("Stats").font(.largeTitle).bold().padding(40)
            Divider().padding(0)
            Spacer()
            Text(String(format: "You've won %d times", StatsView.timesWon))
            Text(String(format: "You've lost %d times", StatsView.timesLost))
            Spacer()
        }
        .onAppear {
            reload.toggle()
        }
    }
}
