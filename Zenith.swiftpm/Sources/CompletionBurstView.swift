import SwiftUI

// MARK: - CompletionBurstView

struct CompletionBurstView: View {
    struct Particle: Identifiable {
        let id = UUID()
        let angle: Double
        let speed: Double
        let color: Color
        let size: Double
        let trail: Double
    }

    let particles: [Particle] = (0..<120).map { i in
        let colors: [Color] = [.zenithCyan, .zenithBlue, .zenithPurple, .white, .zenithGold,
                               Color(red:1,green:0.9,blue:0.3), Color(red:0,green:1,blue:0.8)]
        return Particle(
            angle: Double(i) / 120.0 * .pi * 2 + Double.random(in: -0.1...0.1),
            speed: Double.random(in: 60...280),
            color: colors[i % colors.count],
            size: Double.random(in: 2...10),
            trail: Double.random(in: 0.3...1.0)
        )
    }

    @State private var progress: Double = 0
    @State private var ringScale: Double = 0.01
    @State private var ringOpacity: Double = 0.9
    @State private var flashOpacity: Double = 0.6

    var body: some View {
        GeometryReader { geo in
            let center = CGPoint(x: geo.size.width / 2, y: geo.size.height / 2)
            ZStack {
                // Screen flash
                Color.white
                    .opacity(flashOpacity)
                    .ignoresSafeArea()
                    .allowsHitTesting(false)

                // Golden shockwave ring
                Circle()
                    .stroke(LinearGradient(colors: [.zenithGold, .zenithCyan, .zenithGold],
                                          startPoint: .topLeading, endPoint: .bottomTrailing),
                            lineWidth: 3)
                    .frame(width: 60, height: 60)
                    .scaleEffect(ringScale)
                    .opacity(ringOpacity)
                    .position(center)

                // Secondary ring
                Circle()
                    .stroke(Color.white.opacity(0.4), lineWidth: 1.5)
                    .frame(width: 60, height: 60)
                    .scaleEffect(ringScale * 0.7)
                    .opacity(ringOpacity * 0.6)
                    .position(center)

                // Particles
                ForEach(particles) { p in
                    Circle()
                        .fill(p.color)
                        .frame(width: p.size, height: p.size)
                        .shadow(color: p.color.opacity(0.8), radius: p.size)
                        .position(
                            x: center.x + cos(p.angle) * p.speed * progress,
                            y: center.y + sin(p.angle) * p.speed * progress
                        )
                        .opacity(max(0, (1 - progress) * p.trail))
                }
            }
        }
        .drawingGroup()
        .onAppear {
            withAnimation(.easeOut(duration: 0.12)) { flashOpacity = 0 }
            withAnimation(.spring(response: 1.4, dampingFraction: 0.55)) { ringScale = 7.0 }
            withAnimation(.easeOut(duration: 1.5).delay(0.1)) { ringOpacity = 0 }
            withAnimation(.easeOut(duration: 1.6)) { progress = 1.0 }
        }
        .allowsHitTesting(false)
    }
}
