import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

// MARK: - Haptics

@MainActor
func softHaptic() {
    #if canImport(UIKit) && !os(visionOS)
    let generator = UIImpactFeedbackGenerator(style: .soft)
    generator.prepare()
    generator.impactOccurred()
    #endif
}

@MainActor
func lightHaptic() {
    #if canImport(UIKit) && !os(visionOS)
    let generator = UIImpactFeedbackGenerator(style: .light)
    generator.prepare()
    generator.impactOccurred()
    #endif
}

@MainActor
func mediumHaptic() {
    #if canImport(UIKit) && !os(visionOS)
    let generator = UIImpactFeedbackGenerator(style: .medium)
    generator.prepare()
    generator.impactOccurred()
    #endif
}

@MainActor
func heavyHaptic() {
    #if canImport(UIKit) && !os(visionOS)
    let generator = UIImpactFeedbackGenerator(style: .heavy)
    generator.prepare()
    generator.impactOccurred()
    #endif
}

@MainActor
func successHaptic() {
    #if canImport(UIKit) && !os(visionOS)
    let generator = UINotificationFeedbackGenerator()
    generator.prepare()
    generator.notificationOccurred(.success)
    #endif
}

@MainActor
func errorHaptic() {
    #if canImport(UIKit) && !os(visionOS)
    let generator = UINotificationFeedbackGenerator()
    generator.prepare()
    generator.notificationOccurred(.error)
    #endif
}
