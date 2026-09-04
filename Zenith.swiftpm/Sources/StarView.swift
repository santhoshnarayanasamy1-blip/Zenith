import SwiftUI

// MARK: - StarView

struct StarView: View {
    let star: Star
    let isConnected: Bool
    let isBlinking: Bool
    
    @State private var rotation: Double = 0
    @State private var twinkleAmount: Double = 1.0
    
    var body: some View {
        ZStack {
            if star.isAnchor {
                // 1. Sharp Sparkle Rays
                ForEach(0..<3) { i in
                    Capsule()
                        .fill(star.color.opacity(0.6 * twinkleAmount))
                        .frame(width: isPad ? 36 : 24, height: isPad ? 1.2 : 0.8)
                        .rotationEffect(.degrees(Double(i) * 60 + rotation))
                }
                
                // 2. Focused Inner Core
                Circle()
                    .fill(star.color.opacity(0.35 * twinkleAmount))
                    .frame(width: isPad ? 14 : 10, height: isPad ? 14 : 10)
                
                // 3. Sharp White Center
                Circle()
                    .fill(.white)
                    .frame(width: isPad ? 8 : 6, height: isPad ? 8 : 6)
                    .opacity(0.9 + 0.1 * twinkleAmount)
                
            } else if isConnected {
                // Connected star - Sharp & Living
                ZStack {
                    Circle()
                        .fill(RadialGradient(colors: [Color.zenithCyan.opacity(0.12 * twinkleAmount), .clear], center: .center, startRadius: 0, endRadius: 10))
                        .frame(width: 18, height: 18)
                    
                    Circle()
                        .fill(Color.white)
                        .frame(width: isPad ? 7 : 5, height: isPad ? 7 : 5)
                        .shadow(color: Color.zenithCyan.opacity(0.6), radius: 3)
                        .opacity(0.85 + 0.15 * twinkleAmount)
                }
            } else {
                // Unconnected — Point
                Circle()
                    .fill(Color.white.opacity(0.5 + 0.3 * twinkleAmount))
                    .frame(width: isPad ? 6 : 4, height: isPad ? 6 : 4)
            }
        }
        .opacity(isBlinking ? (twinkleAmount > 0.5 ? 1.0 : 0.0) : 1.0)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(star.name)\(star.isAnchor ? ", anchor star" : "")")
        .accessibilityValue(isConnected ? "Connected" : "Not connected")
        .accessibilityAddTraits(.isButton)
        .accessibilityHint(star.isAnchor ? "Starts your constellation connection" : "A star to be connected")
        .onAppear {
            if star.isAnchor {
                withAnimation(.linear(duration: 12).repeatForever(autoreverses: false)) {
                    rotation = 360
                }
            }
            startContinuousTwinkle()
        }
    }
    
    private func startContinuousTwinkle() {
        let duration = Double.random(in: 2.0...3.5)
        let delay = Double.random(in: 0...1)
        withAnimation(.easeInOut(duration: duration).repeatForever(autoreverses: true).delay(delay)) {
            twinkleAmount = 0.65
        }
    }
}

// MARK: - StarLabelView

struct StarLabelView: View {
    let star: Star
    let isAnchor: Bool
    let isConnected: Bool
    var offset: CGSize = CGSize(width: 0, height: -22)

    var body: some View {
        Text(star.name.capitalized)
            .font(.system(size: 13, weight: .semibold, design: .rounded))
            .foregroundStyle(isConnected ? Color.Gradients.intense : Color.Gradients.body)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(.ultraThinMaterial)
            .clipShape(Capsule())
            .offset(offset)
            .opacity(isConnected ? 1.0 : 0.4)
    }
}

