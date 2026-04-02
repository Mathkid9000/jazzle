//
//  GameView.swift
//  FinalProject
//
//  Created by Mac User on 12/6/25.
//

import Foundation
import SwiftUI

// From https://stackoverflow.com/questions/56610957/is-there-a-method-to-blur-a-background-in-swiftui
struct VisualEffectView: UIViewRepresentable {
    var effect: UIVisualEffect?
    func makeUIView(context: UIViewRepresentableContext<Self>) -> UIVisualEffectView { UIVisualEffectView() }
    func updateUIView(_ uiView: UIVisualEffectView, context: UIViewRepresentableContext<Self>) { uiView.effect = effect }
}

struct GameView: View {
    public var game: AudioGuessingGame = AudioGuessingGame()
    @State var currentGuess: String = ""
    @State var wonGame: Bool = false
    @State var lostGame: Bool = false
    @State var showResult: Bool = false

    var body: some View {
        ZStack {
            VStack {
                Spacer()
                    .frame(height: 30)
                Text("Attempt \(game.getGuessCount())/\(GuessingGame.ALLOWED_GUESSES)")
                Spacer()
                    .frame(height: 20)
                ForEach(Array(game.getGuesses().enumerated()), id: \.offset) { i, guess in
                    GuessTile(won: (i >= game.getGuessCount() - 1) && wonGame, i: i, guess: guess)
                }
                Spacer()
                
                // Audio Player
                AudioPlayerView(url: game.getSongURL(), clipDuration: Double(game.getClipSeconds()), true, game.getStartPos())
                    .padding(EdgeInsets(top: 0, leading: 40, bottom: -5, trailing: 40))
                
                // Allow the player to input guesses
                HStack {
                    TextField("Enter your guess", text: $currentGuess)
                        .padding()
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 300)
                        .padding(EdgeInsets(top: 0, leading: 30, bottom: 0, trailing: 0))
                    Spacer()
                    Button(action: {
                        if (wonGame || lostGame) { return }
                        
                        let output = game.testGuess(guess: currentGuess)
                        if (output.0 == true) {
                            wonGame = true
                            StatsView.updateStats(wonGame: true)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                showResult = true
                            }
                            print("You win")
                        }
                        else if (output.1 == true) {
                            lostGame = true
                            StatsView.updateStats(wonGame: false)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                showResult = true
                            }
                            print("You lose")
                        }
                        currentGuess = "."
                        currentGuess = ""
                    }, label: {
                        Label("Guess ", systemImage: "enter.fill")
                            .frame(width: 60)
                            .padding(EdgeInsets(top: 6, leading: 10, bottom: 6, trailing: 10))
                            .border(Color.gray)
                    })
                    .padding(EdgeInsets(top: 0, leading: -20, bottom: 0, trailing: 30))
                }
            }
            
            if ((wonGame || lostGame) && showResult) {
                VisualEffectView(effect: UIBlurEffect(style: .extraLight))
                    .edgesIgnoringSafeArea(.all)
                    .opacity(0.8)
                
                RoundedRectangle(cornerSize: CGSize(width: 20, height: 20))
                    .stroke(Color.black, lineWidth: 1)
                    .frame(width: 300, height: 260)
                    .background(Color.white)
                    .overlay(
                        VStack {
                            Text(wonGame ? "🎉 You Win 🎉" : "😞 You Lost 😞")
                                .font(.largeTitle).bold()
                                .padding(EdgeInsets(top: 20, leading: 0, bottom: 0, trailing: 10))
                            Text("\(game.getGuessCount())/\(GuessingGame.ALLOWED_GUESSES) attempts used")
                            Divider()
                                .padding(10)
                            Text("The answer was\n\(game.getAnswer())")
                                .multilineTextAlignment(.center)
                                .padding(5)
                            Button(action: {
                                game.reload()
                                currentGuess = ""
                                wonGame = false
                                lostGame = false
                                showResult = false
                            }, label: {
                                Text("Load new Puzzle")
                                    .padding(EdgeInsets(top: 10, leading: 30, bottom: 10, trailing: 30))
                                    .border(Color.gray, width: 1)
                            })
                        }
                    )
            }
        }
        .onAppear {
            AudioPlayerView.stopPlayer()
        }
    }
}

#Preview {
    GameView()
}
