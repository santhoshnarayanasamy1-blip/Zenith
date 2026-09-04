import SwiftUI
import Foundation

// MARK: - Enums

enum GamePhase: Sendable, Equatable {
    case blackScreen, splash, menu, playing, zoomReveal, mythology, rewardScenery, completed
}

enum Difficulty: String, Sendable, CaseIterable {
    case easy = "Easy"
    case medium = "Medium"
}

enum Season: String, Sendable, CaseIterable {
    case winter = "Winter"
    case spring = "Spring"
    case summer = "Summer"
    case autumn = "Autumn"

    var emoji: String {
        switch self {
        case .winter: return "❄️"
        case .spring: return "🌸"
        case .summer: return "☀️"
        case .autumn: return "🍂"
        }
    }

    var dateRange: String {
        switch self {
        case .winter: return "December – February"
        case .spring: return "March – May"
        case .summer: return "June – August"
        case .autumn: return "September – November"
        }
    }

    var color: Color {
        switch self {
        case .winter: return Color(red: 0.5, green: 0.8, blue: 1.0)
        case .spring: return Color(red: 0.5, green: 0.9, blue: 0.5)
        case .summer: return Color(red: 1.0, green: 0.85, blue: 0.3)
        case .autumn: return Color(red: 1.0, green: 0.5, blue: 0.2)
        }
    }
}

enum SceneryType: String, CaseIterable, Sendable {
    case northernLights, arcticFjord, frozenTundra, mountainSummit, borealForest
}

// MARK: - Models

struct Star: Identifiable, Equatable, Sendable {
    let id: UUID
    let name: String
    let normalizedPosition: CGPoint
    let isAnchor: Bool
    let brightness: Double
    let color: Color

    init(name: String, x: Double, y: Double, isAnchor: Bool = false, brightness: Double = 0.8) {
        self.id = UUID()
        self.name = name
        self.normalizedPosition = CGPoint(x: x, y: y)
        self.isAnchor = isAnchor
        self.brightness = brightness
        
        // Random celestial color
        let colors: [Color] = [.white, .zenithCyan, .zenithGold, .zenithBlue, .zenithPurple, .white.opacity(0.8)]
        self.color = colors.randomElement() ?? .white
    }
}

struct Connection: Identifiable, Equatable, Sendable {
    let id: UUID
    let fromIndex: Int
    let toIndex: Int

    init(fromIndex: Int, toIndex: Int) {
        self.id = UUID()
        self.fromIndex = fromIndex
        self.toIndex = toIndex
    }
}

struct Constellation: Identifiable, Sendable {
    let id: String
    let name: String
    let latinName: String
    let emoji: String
    let difficulty: Difficulty
    let season: Season
    let stars: [Star]
    let validConnections: [(Int, Int)]
    let funFact: String
    let greekMythology: String
    let romanMythology: String
    let relatedConstellations: [(name: String, relationship: String)]
    
    init(id: String, name: String, latinName: String, emoji: String, difficulty: Difficulty, season: Season,
         stars: [Star], validConnections: [(Int, Int)], funFact: String, greekMythology: String, romanMythology: String,
         relatedConstellations: [(name: String, relationship: String)] = []) {
        self.id = id
        self.name = name
        self.latinName = latinName
        self.emoji = emoji
        self.difficulty = difficulty
        self.season = season
        self.stars = stars
        self.validConnections = validConnections
        self.funFact = funFact
        self.greekMythology = greekMythology
        self.romanMythology = romanMythology
        self.relatedConstellations = relatedConstellations
    }
}
