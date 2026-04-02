//
//  GuessingGame.swift
//  FinalProject
//
//  Created by Mac User on 12/6/25.
//

import Foundation
import AVFoundation

class GuessingGame {
    @Published public var guesses: [String] = []
    @Published public var clipSeconds: Int
    public var startPos: Double = 0
    public var songURL: URL? = nil
    public static let SECONDS = [ 3, 5, 10, 15, 20, 30 ]

    public var solution: SongData
    public static let ALLOWED_GUESSES: Int = 6
    
    init(solution: SongData) {
        self.solution = solution
        self.clipSeconds = GuessingGame.SECONDS[0]
        
        songURL = GuessingGame.getSongURL(name: solution.file)
        do {
            startPos = Double.random(in: 0...(Double(try AVAudioPlayer(contentsOf: songURL!).duration) - Double(GuessingGame.SECONDS.last ?? 30) - 1))
        }
        catch let error {
            print(error.localizedDescription)
        }
    }
    
    public func compareGuess(guess: String) -> Bool {
        let isCorrect = guess.uppercased().replacingOccurrences(of: "[^a-zA-Z0-9]", with: "", options: .regularExpression).elementsEqual(solution.title.uppercased().replacingOccurrences(of: "[^a-zA-Z0-9]", with: "", options: .regularExpression))
        return isCorrect
    }
    
    static func getSongURL(name: String) -> URL? {
        guard let path = Bundle.main.path(forResource: name, ofType:"mp3") else { print("Could not find file: \(name) "); return nil }
        let url = URL(fileURLWithPath: path)
        return url
    }
}
