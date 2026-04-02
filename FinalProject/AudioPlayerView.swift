//
//  AudioPlayer.swift
//  FinalProject
//
//  Created by Mac User on 12/4/25.
//

import Foundation
import SwiftUI
import AVFoundation

var AUDIO_PLAYER: AVAudioPlayer?

struct AudioPlayerView: View {
    @State var isPlaying: Bool = false
    @State var playState: Int = 0
    @State var animationAmount: Double = 0
    @State var doAnimation: Bool = false
    let url: URL?
    let clipDuration: Double
    let showSeconds: Bool
    let startPos: Double
    
    init(url: URL?, clipDuration: Double, _ showSeconds: Bool, _ startPos: Double) {
        self.url = url
        self.clipDuration = clipDuration
        self.showSeconds = showSeconds
        self.startPos = startPos
    }
    
    var body: some View {
        VStack {
            if (showSeconds) {
                RoundedRectangle(cornerSize: CGSize(width: 10, height: 10))
                    .frame(height: 2)
                    .padding(20)
                    .overlay(
                        Circle()
                            .frame(width: 20, height: 20)
                            .offset(x: doAnimation ? 150 : -150)
                            .animation(.linear(duration: doAnimation ? clipDuration : 0), value: doAnimation ? animationAmount : 0)
                    )
            }
            Button(action: {
                if (isPlaying) {
                    AUDIO_PLAYER?.stop()
                    isPlaying = false
                    doAnimation = false
                    return;
                }
                                
                playClip(url: url!, start: startPos, duration: clipDuration)
            }, label: {
                HStack {
                    Label("Play Song", systemImage: isPlaying ? "pause.fill" : "play.fill")
                    if (showSeconds) {
                        Spacer()
                        Text("\(Int(clipDuration)) seconds")
                            .italic()
                    }
                }
            })
        }
        .onAppear {
            if (isPlaying && AUDIO_PLAYER != nil && (!AUDIO_PLAYER!.isPlaying || AUDIO_PLAYER!.url != url)) {
                isPlaying = false
                doAnimation = false
                animationAmount = 0
                playState = 0
            }
        }
    }
    
    static func stopPlayer() {
        if (AUDIO_PLAYER == nil) { return }
        AUDIO_PLAYER!.stop()
    }
    
    func playClip(url: URL, start: Double, duration: Double) {
        if (AUDIO_PLAYER != nil && AUDIO_PLAYER!.isPlaying) {
            print("Audio player is busy")
            return
        }
        
        isPlaying = true
        animationAmount += 1
        doAnimation = true
        playState = (playState + 1) % 1000

        do {
            AUDIO_PLAYER = try AVAudioPlayer(contentsOf: url)
            
            AUDIO_PLAYER!.currentTime = start
            AUDIO_PLAYER!.play()
            let state = playState
            var newDur = duration
            
            if (duration == -1) { newDur = Double(AUDIO_PLAYER!.duration) }
            DispatchQueue.main.asyncAfter(deadline: .now() + newDur) {
                if (AUDIO_PLAYER!.isPlaying && isPlaying && playState == state) {
                    AUDIO_PLAYER!.stop()
                    isPlaying = false
                    doAnimation = false
                }
            }
        } catch let error {
            print(error.localizedDescription)
        }
    }
}
