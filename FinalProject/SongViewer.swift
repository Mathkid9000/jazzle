//
//  SongViewer.swift
//  FinalProject
//
//  Created by Mac User on 12/7/25.
//

import Foundation
import SwiftUI

class SongData: Hashable {
    static func == (lhs: SongData, rhs: SongData) -> Bool {
        return lhs.title == rhs.title
    }
    
    let file: String
    let title: String
    
    init(file: String, title: String) {
        self.file = file
        self.title = title
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(title)
    }
}

struct SongViewer: View {
    public static var SONG_DATASET: [SongData] = [
        SongData(file: "steps", title: "Seven Steps to Heaven"),
        SongData(file: "al", title: "Autumn Leaves"),
        SongData(file: "ira", title: "I'll Remember April"),
        SongData(file: "jol", title: "Just One Look"),
        SongData(file: "se", title: "Star Eyes"),
        SongData(file: "sfta", title: "Scrapple from the Apple"),
        SongData(file: "tagb", title: "Things are Getting Better"),
        SongData(file: "tingl", title: "There is No Greater Love"),
        SongData(file: "wfd", title: "Waltz for Debby"),
        SongData(file: "u7", title: "Unit 7"),
        SongData(file: "smpwc", title: "Someday My Prince Will Come"),
        SongData(file: "rm", title: "Recorda Me"),
        SongData(file: "pl", title: "Parks Lope"),
        SongData(file: "otssots", title: "On The Sunny Side of the Street"),
        SongData(file: "lb", title: "Lady Bird"),
        SongData(file: "js", title: "Joy Spring"),
        SongData(file: "igr", title: "I Got Rhythm"),
        SongData(file: "ie", title: "Infant Eyes"),
        SongData(file: "icgs", title: "I Can't Get Started"),
        SongData(file: "ayr", title: "Are You Real?"),
    ]
    
    init() {
        SongViewer.SONG_DATASET.sort(by: {$0.title < $1.title})
    }
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVGrid(columns: [GridItem(.fixed(180)), GridItem(.fixed(180))], spacing: 10, content: {
                    ForEach(Array(SongViewer.SONG_DATASET.enumerated()), id: \.element) { index, song in
                        RoundedRectangle(cornerSize: CGSize(width: 20, height: 20))
                            .stroke(Color.black)
                            .frame(width: 180, height: 180)
                            .background(Color.white)
                            .overlay(
                                VStack {
                                    Text(song.title)
                                        .font(.title3).bold()
                                        .padding(20)
                                        .frame(height: 150)
                                        .multilineTextAlignment(.center)
                                    Spacer()
                                    AudioPlayerView(url: GuessingGame.getSongURL(name: song.file), clipDuration: -1, false, 0)
                                        .padding(-40)
                                    Spacer()
                                }
                            )
                    }
                })
            }
            Spacer()
        }
        .onAppear {
            AudioPlayerView.stopPlayer()
        }
    }
}

#Preview {
    SongViewer()
}
