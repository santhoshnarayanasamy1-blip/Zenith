import SwiftUI
import UIKit

// MARK: - Color Constants

extension Color {
    // Premium Deep Space Palette
    // Interstellar Refined Palette
    static let zenithCyan     = Color(red: 0.00, green: 0.80, blue: 0.95) // Softer, more aesthetic
    static let zenithBlue     = Color(red: 0.20, green: 0.50, blue: 0.90)
    static let zenithPurple   = Color(red: 0.65, green: 0.45, blue: 0.95)
    static let zenithGold     = Color(red: 0.95, green: 0.80, blue: 0.30)
    
    // Space Gradients
    static let spaceDeepest = Color(red: 0.00, green: 0.00, blue: 0.04)
    static let spaceDeep    = Color(red: 0.01, green: 0.01, blue: 0.08)
    static let spaceMid     = Color(red: 0.03, green: 0.05, blue: 0.15)
    static let spaceLight   = Color(red: 0.05, green: 0.08, blue: 0.22)
    
    // Text Gradients
    enum Gradients {
        static let title = LinearGradient(
            colors: [.white, Color(red: 0.9, green: 0.95, blue: 1.0), Color.zenithCyan.opacity(0.8)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let subtitle = LinearGradient(
            colors: [.white.opacity(0.9), Color.zenithCyan.opacity(0.6)],
            startPoint: .leading, endPoint: .trailing
        )
        static let body = LinearGradient(
            colors: [.white.opacity(0.95), .white.opacity(0.85)],
            startPoint: .top, endPoint: .bottom
        )
        static let intense = LinearGradient(
            colors: [.white, Color.zenithCyan.opacity(0.9), Color.zenithBlue.opacity(0.7)],
            startPoint: .leading, endPoint: .trailing
        )
    }
}

// MARK: - Animation Timings

extension Animation {
    static let interstellarStandard = Animation.timingCurve(0.25, 0.1, 0.25, 1.0, duration: 1.2)
    static let interstellarElegant  = Animation.timingCurve(0.4, 0.0, 0.2, 1.0, duration: 0.8)
    static let interstellarCinematic = Animation.timingCurve(0.65, 0.05, 0.36, 1.0, duration: 2.0)
}

// MARK: - Helper Shapes

struct TopRoundedRectangle: Shape {
    var radius: CGFloat
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.maxY))
        path.addLine(to: CGPoint(x: 0, y: radius))
        path.addArc(center: CGPoint(x: radius, y: radius), radius: radius, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
        path.addLine(to: CGPoint(x: rect.width - radius, y: 0))
        path.addArc(center: CGPoint(x: rect.width - radius, y: radius), radius: radius, startAngle: .degrees(270), endAngle: .degrees(0), clockwise: false)
        path.addLine(to: CGPoint(x: rect.width, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - Cross-platform compatibility

var isPad: Bool {
    #if os(iOS)
    return UIDevice.current.userInterfaceIdiom == .pad
    #else
    return true // Assume iPad-like proportions for Mac
    #endif
}

var isMac: Bool {
    #if os(macOS)
    return true
    #else
    return false
    #endif
}

// MARK: - Visual Effect View (Blur)

struct VisualEffectView: View {
    var body: some View {
        #if os(iOS)
        Rectangle().fill(.ultraThinMaterial)
        #else
        Rectangle().fill(.ultraThinMaterial) // macOS supports .ultraThinMaterial too
        #endif
    }
}

extension View {
    func glassBackground(cornerRadius: CGFloat = 24) -> some View {
        self
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(.ultraThinMaterial)
                    
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            LinearGradient(
                                colors: [.white.opacity(0.05), .clear, Color.zenithCyan.opacity(0.03)],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            )
                        )
                    
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .strokeBorder(
                            LinearGradient(
                                colors: [.white.opacity(0.25), .white.opacity(0.08)],
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            ),
                            lineWidth: 0.5
                        )
                }
                .shadow(color: .black.opacity(0.2), radius: 20, y: 10)
            )
    }
    
    // Adaptive font helper
    func adaptiveFont(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .rounded) -> some View {
        let scaledSize = isPad ? size : size * 0.85
        return self.font(.system(size: scaledSize, weight: weight, design: design))
    }
}

