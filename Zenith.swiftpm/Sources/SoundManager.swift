import AVFoundation
import SwiftUI

// MARK: - Procedural Ambient Music (Fully Offline, Interstellar-Inspired)

@MainActor
final class SoundManager: ObservableObject {
    static let shared = SoundManager()
    
    private var audioEngine: AVAudioEngine?
    private var playerNode: AVAudioPlayerNode?
    private var isPlaying = false
    private var targetVolume: Float = 0.35
    
    private init() {}
    
    // MARK: - Public API
    
    func startMusic() {
        guard !isPlaying else { return }
        
        #if os(iOS)
        do {
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default, options: .mixWithOthers)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio session setup failed: \(error)")
            return
        }
        #endif
        
        setupEngine()
        isPlaying = true
    }
    
    func stopMusic() {
        audioEngine?.stop()
        playerNode?.stop()
        isPlaying = false
    }
    
    // MARK: - Engine Setup
    
    private func setupEngine() {
        let engine = AVAudioEngine()
        let player = AVAudioPlayerNode()
        
        let sampleRate: Double = 44100
        let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 2)!
        
        engine.attach(player)
        engine.connect(player, to: engine.mainMixerNode, format: format)
        engine.mainMixerNode.outputVolume = targetVolume
        
        // Generate 16-second ambient loop for more variation
        let duration: Double = 16.0
        let frameCount = AVAudioFrameCount(sampleRate * duration)
        
        guard let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount) else { return }
        buffer.frameLength = frameCount
        
        guard let leftChannel = buffer.floatChannelData?[0],
              let rightChannel = buffer.floatChannelData?[1] else { return }
        
        // Synthesize rich cinematic ambient tones (Interstellar-inspired organ drone)
        for i in 0..<Int(frameCount) {
            let t = Double(i) / sampleRate
            
            // Deep organ drone (fundamental A1)
            let drone = sin(2.0 * .pi * 55.0 * t) * 0.07
            
            // Perfect fifth above (E2) - creates power chord feel
            let fifth = sin(2.0 * .pi * 82.41 * t) * 0.04 * (0.5 + 0.5 * sin(0.12 * t))
            
            // Octave (A2)
            let octave = sin(2.0 * .pi * 110.0 * t) * 0.035 * (0.5 + 0.5 * sin(0.08 * t + 1.0))
            
            // Ethereal pad layers with slow filter sweep
            let pad1 = sin(2.0 * .pi * 164.81 * t) * 0.025 * (0.4 + 0.6 * sin(0.06 * t + 2.0))
            let pad2 = sin(2.0 * .pi * 220.0 * t) * 0.015 * (0.3 + 0.7 * sin(0.05 * t + 3.0))
            
            // Shimmer (high harmonics - creates sparkle)
            let shimmer1 = sin(2.0 * .pi * 329.63 * t) * 0.008 * (0.5 + 0.5 * sin(0.15 * t + 0.5))
            let shimmer2 = sin(2.0 * .pi * 440.0 * t) * 0.005 * (0.5 + 0.5 * sin(0.1 * t + 1.5))
            let shimmer3 = sin(2.0 * .pi * 659.26 * t) * 0.003 * (0.4 + 0.6 * sin(0.18 * t + 2.5))
            
            // Sub-bass pulse
            let sub = sin(2.0 * .pi * 36.71 * t) * 0.05 * (0.5 + 0.5 * sin(0.04 * t))
            
            // Ghostly choir overtone (very soft)
            let choir = sin(2.0 * .pi * 880.0 * t) * 0.002 * (0.3 + 0.7 * sin(0.07 * t + 4.0))
            
            // Combine left channel
            let sample = Float(drone + fifth + octave + pad1 + pad2 + shimmer1 + shimmer2 + shimmer3 + sub + choir)
            
            // Stereo widening with subtle phase offsets for right channel
            let rightSample = Float(
                drone +
                sin(2.0 * .pi * 82.41 * t + 0.35) * 0.04 * (0.5 + 0.5 * sin(0.12 * t)) +
                sin(2.0 * .pi * 110.0 * t + 0.5) * 0.035 * (0.5 + 0.5 * sin(0.08 * t + 1.0)) +
                sin(2.0 * .pi * 164.81 * t + 0.2) * 0.025 * (0.4 + 0.6 * sin(0.06 * t + 2.0)) +
                pad2 + shimmer1 +
                sin(2.0 * .pi * 440.0 * t + 0.4) * 0.005 * (0.5 + 0.5 * sin(0.1 * t + 1.5)) +
                shimmer3 + sub + choir
            )
            
            // Crossfade envelope for seamless looping
            var envelope: Float = 1.0
            let fadeFrames = Int(sampleRate * 1.0)
            if i < fadeFrames {
                envelope = Float(i) / Float(fadeFrames)
            } else if i > Int(frameCount) - fadeFrames {
                envelope = Float(Int(frameCount) - i) / Float(fadeFrames)
            }
            
            leftChannel[i] = sample * envelope
            rightChannel[i] = rightSample * envelope
        }
        
        // Schedule buffer to loop infinitely
        player.scheduleBuffer(buffer, at: nil, options: .loops, completionHandler: nil)
        
        do {
            try engine.start()
            player.play()
            
            // Smooth fade in from silence
            engine.mainMixerNode.outputVolume = 0
            fadeVolume(engine: engine, to: targetVolume, duration: 2.5)
        } catch {
            print("Audio engine failed to start: \(error)")
        }
        
        self.audioEngine = engine
        self.playerNode = player
    }
    
    private func fadeVolume(engine: AVAudioEngine, to target: Float, duration: Double) {
        let steps = 50
        let stepDuration = duration / Double(steps)
        let startVolume = engine.mainMixerNode.outputVolume
        let volumeStep = (target - startVolume) / Float(steps)
        
        for i in 1...steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + stepDuration * Double(i)) {
                engine.mainMixerNode.outputVolume = startVolume + volumeStep * Float(i)
            }
        }
    }
}
