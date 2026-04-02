//
//  AudioGuessingGame.swift
//  FinalProject
//
//  Created by Mac User on 12/6/25.
//

import Foundation
import AVFoundation

class AudioGuessingGame: ObservableObject {
    @Published public var model: GuessingGame = createGame()

    public func reload() {
        model = AudioGuessingGame.createGame()
    }
    
    static func createGame() -> GuessingGame {
        let solution = Int.random(in: 0...(SongViewer.SONG_DATASET.count - 1))
        return GuessingGame(solution: SongViewer.SONG_DATASET[solution])
    }
    
    public func testGuess(guess: String) -> (Bool, Bool) {
        let isCorrect = model.compareGuess(guess: guess)
        let numGuesses = getGuessCount()
        model.clipSeconds = GuessingGame.SECONDS[numGuesses >= GuessingGame.ALLOWED_GUESSES - 1 ? GuessingGame.ALLOWED_GUESSES - 1 : numGuesses + 1 ]
        model.guesses.append(guess == "" ? "Guess Skipped" : guess.uppercased())
        return (isCorrect, numGuesses + 1 >= GuessingGame.ALLOWED_GUESSES)
    }
    
    public func getSongURL() -> URL {
        return model.songURL!
    }
    
    public func getClipSeconds() -> Int {
        return model.clipSeconds
    }
    
    public func getStartPos() -> Double {
        return model.startPos
    }
    
    public func getGuesses() -> [String] {
        return model.guesses
    }
    
    public func getGuessCount() -> Int {
        return model.guesses.count
    }
    
    public func getAnswer() -> String {
        return model.solution.title.uppercased()
    }
}
