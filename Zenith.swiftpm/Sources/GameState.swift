import SwiftUI
import AVFoundation
import Combine

@MainActor
@Observable
final class GameState {
    var phase: GamePhase = .blackScreen
    var currentConstellation: Constellation? = nil
    var completedConstellations: Set<String> = []
    var connectedStars: [Int] = []
    var drawnConnections: [Connection] = []
    var undoStack: [[Connection]] = []
    var redoStack: [[Connection]] = []
    var wrongAttempts: Int = 0
    var showHint: Bool = false
    var showAurora: Bool = false
    var encouragementIndex: Int = 0
    var seenSceneries: Set<SceneryType> = []
    var currentScenery: SceneryType = .northernLights
    var isBlinking: Bool = false
    var showCompletionBurst: Bool = false
    // Step-by-step guided teaching
    var guidedModeAvailable: Bool = false
    var isInGuidedMode: Bool = false
    var guidedStepIndex: Int = 0   // which connection to show next
    var isTutorialActive: Bool = false
    
    // Persistence for Tutorial
    var hasCompletedTutorial: Bool {
        get { UserDefaults.standard.bool(forKey: "hasCompletedTutorial") }
        set { UserDefaults.standard.set(newValue, forKey: "hasCompletedTutorial") }
    }

    var synthesizer: AVSpeechSynthesizer? = Bundle.main.bundleIdentifier != nil ? AVSpeechSynthesizer() : nil

    let encouragements: [String] = [
        "Trust your instincts. You're closer than you think.",
        "Every explorer takes a wrong turn. Keep going.",
        "Look for the golden anchor star — it guides your path.",
        "The sky rewards patience. You've got this.",
        "Wrong? The ancient Greeks got lost too. Try again.",
        "There's no rush here. The night sky is yours.",
        "You're learning what sailors once used to survive.",
        "Each connection you make is history coming alive."
    ]

    var currentEncouragement: String {
        encouragements[encouragementIndex % encouragements.count]
    }

    var winterComplete: Bool {
        ConstellationDatabase.winter.allSatisfy { completedConstellations.contains($0.id) }
    }
    var springComplete: Bool {
        ConstellationDatabase.spring.allSatisfy { completedConstellations.contains($0.id) }
    }
    var summerComplete: Bool {
        ConstellationDatabase.summer.allSatisfy { completedConstellations.contains($0.id) }
    }
    var autumnComplete: Bool {
        ConstellationDatabase.autumn.allSatisfy { completedConstellations.contains($0.id) }
    }
    var springUnlocked: Bool { winterComplete }
    var summerUnlocked: Bool { springComplete }
    var autumnUnlocked: Bool { summerComplete }
    var allComplete: Bool { completedConstellations.count == 19 }

    func isSeasonUnlocked(_ season: Season) -> Bool {
        switch season {
        case .winter: return true
        case .spring: return springUnlocked
        case .summer: return summerUnlocked
        case .autumn: return autumnUnlocked
        }
    }

    func startConstellation(_ c: Constellation) {
        currentConstellation = c
        connectedStars = [0]
        drawnConnections = []
        undoStack = []
        redoStack = []
        wrongAttempts = 0
        showHint = false
        guidedModeAvailable = false
        isInGuidedMode = false
        guidedStepIndex = 0
        isBlinking = false
        showCompletionBurst = false
        phase = .playing
    }

    func startTutorial() {
        isTutorialActive = true
        startConstellation(ConstellationDatabase.orion)
        isInGuidedMode = true
    }

    func isStarConnected(_ index: Int) -> Bool {
        connectedStars.contains(index)
    }

    func attemptConnection(fromIndex: Int, toIndex: Int) -> Bool {
        guard let c = currentConstellation else { return false }
        // Check if this specific connection already exists
        let alreadyExists = drawnConnections.contains(where: {
            ($0.fromIndex == fromIndex && $0.toIndex == toIndex) ||
            ($0.fromIndex == toIndex && $0.toIndex == fromIndex)
        })
        guard !alreadyExists else { return false }
        guard isStarConnected(fromIndex) || isStarConnected(toIndex) else { return false }
        
        let valid = c.validConnections.contains(where: {
            ($0.0 == fromIndex && $0.1 == toIndex) ||
            ($0.0 == toIndex && $0.1 == fromIndex)
        })
        if valid {
            undoStack.append(drawnConnections)
            if undoStack.count > 20 { undoStack.removeFirst() }
            redoStack = []
            let conn = Connection(fromIndex: fromIndex, toIndex: toIndex)
            drawnConnections.append(conn)
            connectedStars.append(toIndex)
            
            // Clear hints on success
            wrongAttempts = 0
            showHint = false
            return true
        } else {
            wrongAttempts += 1
            // PROACTIVE GUIDANCE: Hints appear sooner
            if wrongAttempts >= 2 { showHint = true }
            // Auto-guidance immediately triggers
            if wrongAttempts >= 4 {
                guidedModeAvailable = true
                isInGuidedMode = true
            }
            nextEncouragement()
            return false
        }
    }

    func undoLastConnection() {
        guard !drawnConnections.isEmpty else { return }
        redoStack.append(drawnConnections)
        drawnConnections = undoStack.last ?? []
        if !undoStack.isEmpty { undoStack.removeLast() }
        rebuildConnectedStars()
    }

    func redoConnection() {
        guard !redoStack.isEmpty else { return }
        undoStack.append(drawnConnections)
        drawnConnections = redoStack.last ?? []
        if !redoStack.isEmpty { redoStack.removeLast() }
        rebuildConnectedStars()
    }

    private func rebuildConnectedStars() {
        var stars: Set<Int> = [0]
        for conn in drawnConnections {
            stars.insert(conn.fromIndex)
            stars.insert(conn.toIndex)
        }
        connectedStars = Array(stars)
        
        // Ensure guided step advances correctly
        guidedStepIndex = drawnConnections.count
    }

    func isConstellationComplete() -> Bool {
        guard let c = currentConstellation else { return false }
        return drawnConnections.count == c.validConnections.count
    }

    func completeCurrentConstellation() {
        guard let c = currentConstellation else { return }
        completedConstellations.insert(c.id)
        
        // Mark tutorial as complete if we just finished Orion (or whichever is the tutorial one)
        if isTutorialActive {
            hasCompletedTutorial = true
            isTutorialActive = false
        }
        
        if !showAurora && !completedConstellations.isEmpty {
            showAurora = true
        }
        currentScenery = selectRandomScenery()
    }

    func selectRandomScenery() -> SceneryType {
        let unseen = SceneryType.allCases.filter { !seenSceneries.contains($0) }
        let pool = unseen.isEmpty ? SceneryType.allCases : unseen
        let chosen = pool.randomElement() ?? .northernLights
        seenSceneries.insert(chosen)
        return chosen
    }

    func nextEncouragement() {
        encouragementIndex = (encouragementIndex + 1) % encouragements.count
    }

    func speakText(_ text: String) {
        guard let synth = synthesizer else { return }
        synth.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.rate = 0.48
        utterance.pitchMultiplier = 1.05
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synth.speak(utterance)
    }

    func resetAll() {
        completedConstellations = []
        seenSceneries = []
        showAurora = false
        currentConstellation = nil
        connectedStars = []
        drawnConnections = []
        undoStack = []
        redoStack = []
        wrongAttempts = 0
        showHint = false
        encouragementIndex = 0
        isTutorialActive = false
        phase = .splash
    }
}
