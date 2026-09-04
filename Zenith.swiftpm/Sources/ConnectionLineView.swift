import SwiftUI

// MARK: - ConnectionLineView

struct ConnectionLineView: View {
    let from: CGPoint
    let to: CGPoint
    @State private var progress: Double = 0

    var body: some View {
        ZStack {
            // 1. Subtle Glow Line (behind)
            Path { p in
                p.move(to: from)
                p.addLine(to: to)
            }
            .trim(from: 0, to: progress)
            .stroke(
                LinearGradient(
                    colors: [Color.zenithCyan.opacity(0.15), Color.zenithCyan.opacity(0.08), Color.zenithCyan.opacity(0.15)],
                    startPoint: UnitPoint(x: from.x/1000, y: from.y/1000), // Normalized approx
                    endPoint: UnitPoint(x: to.x/1000, y: to.y/1000)
                ),
                lineWidth: 4
            )
            .blur(radius: 2)
            
            // 2. Main Line (Foreground) - Thin and Subtle
            Path { p in
                p.move(to: from)
                p.addLine(to: to)
            }
            .trim(from: 0, to: progress)
            .stroke(
                LinearGradient(
                    colors: [Color.zenithCyan.opacity(0.4), Color.zenithCyan.opacity(0.25), Color.zenithCyan.opacity(0.4)],
                    startPoint: UnitPoint(x: from.x/1000, y: from.y/1000),
                    endPoint: UnitPoint(x: to.x/1000, y: to.y/1000)
                ),
                style: StrokeStyle(lineWidth: 1.5, lineCap: .round)
            )
        }
        .opacity(1.0) // Overall view opacity can be controlled by parent
        .drawingGroup()
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) {
                progress = 1.0
            }
        }
    }
}

// MARK: - GhostHintView

struct GhostHintView: View {
    let from: CGPoint
    let to: CGPoint
    @State private var dashPhase: Double = 0
    @State private var op: Double = 0.15

    var body: some View {
        Path { p in
            p.move(to: from)
            p.addLine(to: to)
        }
        .stroke(
            Color.white.opacity(op),
            style: StrokeStyle(lineWidth: 2.0, lineCap: .round, dash: [8, 10], dashPhase: dashPhase)
        )
        .onAppear {
            withAnimation(.linear(duration: 2).repeatForever(autoreverses: false)) {
                dashPhase = 18
            }
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                op = 0.4
            }
        }
    }
}

// MARK: - GuidedStepArrowView

struct GuidedStepArrowView: View {
    let fromPos: CGPoint
    let toPos: CGPoint
    let fromName: String
    let toName: String
    let isAnchor: Bool
    
    @State private var pulse: Double = 0
    
    var body: some View {
        ZStack {
            // 1. Subtle Trailing path
            Path { p in
                p.move(to: fromPos)
                p.addLine(to: toPos)
            }
            .stroke(Color.zenithGold.opacity(0.3), style: StrokeStyle(lineWidth: 3, lineCap: .round, dash: [8, 12]))
            
            // 2. Pulsing Target Halo
            Circle()
                .stroke(Color.zenithGold.opacity(0.6), lineWidth: 2)
                .frame(width: 50, height: 50)
                .scaleEffect(0.8 + pulse * 0.4)
                .opacity(1.0 - pulse)
                .position(toPos)
            
            // 3. Floating Guidance Label
            VStack(alignment: .center, spacing: 2) {
                Text(isAnchor ? "START AT" : "CONNECT")
                    .adaptiveFont(size: 9, weight: .black)
                    .tracking(2)
                    .foregroundColor(.zenithGold.opacity(0.7))
                
                Text(toName.uppercased())
                    .adaptiveFont(size: 16, weight: .black)
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(Color.black.opacity(0.5))
                    .overlay(Capsule().stroke(Color.zenithGold.opacity(0.35), lineWidth: 1))
            )
            .position(x: toPos.x, y: toPos.y - 55)
            .shadow(color: .black.opacity(0.3), radius: 6)
            
            // 4. Moving Pointer (Arrow)
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .black))
                .foregroundColor(.zenithGold)
                .offset(x: -30 + pulse * 15) // Moves slightly towards target
                .opacity(1.0 - pulse * 0.5)
                .rotationEffect(angleToTarget())
                .position(toPos)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: false)) {
                pulse = 1.0
            }
        }
    }
    
    private func angleToTarget() -> Angle {
        let dx = toPos.x - fromPos.x
        let dy = toPos.y - fromPos.y
        return Angle(radians: atan2(dy, dx))
    }
}
