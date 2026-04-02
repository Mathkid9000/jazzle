//
//  GuessTile.swift
//  FinalProject
//
//  Created by Mac User on 12/7/25.
//

import Foundation
import SwiftUI

struct GuessTile: View {
    let won: Bool
    let i: Int
    let guess: String
    @State var animationAmount = 0
    
    var body: some View {
        RoundedRectangle(cornerSize: CGSize(width: 10, height: 10))
            .stroke(Color.black, lineWidth: 1)
            .frame(height: 50)
            .overlay(
                HStack {
                    Text(String(i+1))
                        .frame(width: 30)
                        .padding(10)
                    Text(guess).frame(width: 150, height: 20, alignment: .leading)
                    Spacer()
                    Text("0:\(String(format: "%02d", GuessingGame.SECONDS[i]))")
                        .frame(width: 50)
                        .padding(25)
                        .italic()
                }
            )
            .background(won ? Color.mint : Color.white)
            .scaleEffect(CGSize(width: 1, height: animationAmount))
            .animation(.easeOut(duration: 0.1), value: animationAmount)
            .padding(EdgeInsets(top: 5, leading: 50, bottom: 0, trailing: 50))
            .onAppear {
                animationAmount = 1
            }
    }
}
