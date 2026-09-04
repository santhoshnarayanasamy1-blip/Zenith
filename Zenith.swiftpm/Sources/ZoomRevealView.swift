import SwiftUI

struct ZoomRevealView: View {
    let gameState: GameState
    
    // Animation states
    @State private var nameOpacity: Double = 0
    @State private var nameScale: Double = 0.5
    @State private var nameBlink: Bool = true
    @State private var subtitleOpacity: Double = 0
    @State private var funFactOpacity: Double = 0
    @State private var continueOpacity: Double = 0
    @State private var bgDimmed: Bool = false
    @State private var lineGlowOpacity: Double = 0
    @State private var starPulse: Bool = false
    
    // Cinematic zoom-out
    @State private var constellationScale: Double = 1.8
    @State private var constellationOpacity: Double = 0
    
    // 150 dedicated stars for this view
    private let localStars: [CGPoint] = (0..<150).map { _ in
        CGPoint(x: Double.random(in: 0...1), y: Double.random(in: 0...1))
    }

    var body: some View {
        GeometryReader { geo in
            let size = geo.size
            ZStack {
                // Background
                NightSkyView(showAurora: true)
                    .overlay(Color.black.opacity(bgDimmed ? 0.6 : 0.0))

                if let c = gameState.currentConstellation {
                    // Main content
                    VStack(spacing: 0) {
                        
                        // ── TOP: Name (Sentence Case) + Subtitle (Subtle Cyan All-Caps) ──
                        VStack(spacing: 12) { // Increased spacing for pro look
                            Text(c.name.capitalized) // Sentence Case
                                .adaptiveFont(size: 68, weight: .bold)
                                .foregroundStyle(Color.Gradients.title)
                                .shadow(color: Color.white.opacity(0.15), radius: 10)
                                .opacity(nameOpacity * (nameBlink ? 1.0 : 0.0))
                                .scaleEffect(nameScale)
                            
                            Text(c.name.uppercased()) // Subtitle All-Caps
                                .adaptiveFont(size: 15, weight: .black)
                                .tracking(8) // Increased tracking for premium feel
                                .foregroundStyle(Color.Gradients.subtitle)
                                .opacity(subtitleOpacity)
                        }
                        .padding(.top, isPad ? 100 : 70) // Perfect top alignment

                        Spacer()

                        // ── CENTER: Constellation with Warm Glow & Local Stars ──
                        Canvas { ctx, canvasSize in
                            let w = canvasSize.width
                            let h = canvasSize.height
                            let t = Date().timeIntervalSinceReferenceDate
                            
                            // Warm radial glow in the center
                            let centerPulse = 0.8 + 0.2 * sin(t * 0.5)
                            ctx.opacity = 0.12 * centerPulse
                            ctx.fill(Path(ellipseIn: CGRect(x: w*0.1, y: h*0.1, width: w*0.8, height: h*0.8)),
                                     with: .radialGradient(Gradient(colors: [.zenithGold, .clear]), center: CGPoint(x: w/2, y: h/2), startRadius: 0, endRadius: w/2))
                            
                            // 150 dedicated twinkling stars for depth
                            for (i, starPos) in localStars.enumerated() {
                                let x = starPos.x * w
                                let y = starPos.y * h
                                let seed = Double(i)
                                let twinkle = 0.3 + 0.7 * (sin(t * (0.8 + seed * 0.5) + seed) + 1.0) / 2.0
                                let r = 0.8 + (seed.truncatingRemainder(dividingBy: 1.5))
                                
                                ctx.opacity = twinkle * 0.4
                                ctx.fill(Path(ellipseIn: CGRect(x: x-r, y: y-r, width: r*2, height: r*2)), with: .color(.white))
                            }
                            
                            // Constellation Geometry
                            let xs = c.stars.map { $0.normalizedPosition.x }
                            let ys = c.stars.map { $0.normalizedPosition.y }
                            guard let minX = xs.min(), let maxX = xs.max(),
                                  let minY = ys.min(), let maxY = ys.max() else { return }
                            
                            let rangeX = max(maxX - minX, 0.01)
                            let rangeY = max(maxY - minY, 0.01)
                            
                            let maxBoxSize: CGFloat = min(w, h) * 0.85
                            let scale = min(maxBoxSize / rangeX, maxBoxSize / rangeY)
                            
                            let drawW = rangeX * scale
                            let drawH = rangeY * scale
                            let offsetX = (w - drawW) / 2.0
                            let offsetY = (h - drawH) / 2.0
                            
                            func point(for normPos: CGPoint) -> CGPoint {
                                return CGPoint(
                                    x: offsetX + (normPos.x - minX) * scale,
                                    y: offsetY + (normPos.y - minY) * scale
                                )
                            }
                            
                            // ── UNIFIED LINES: Interstellar Subtle Style ──
                            for (from, to) in c.validConnections {
                                guard from < c.stars.count, to < c.stars.count else { continue }
                                let p1 = point(for: c.stars[from].normalizedPosition)
                                let p2 = point(for: c.stars[to].normalizedPosition)
                                var path = Path()
                                path.move(to: p1)
                                path.addLine(to: p2)
                                
                                // 1. Subtle Ambient Glow
                                ctx.opacity = 0.2 * lineGlowOpacity
                                ctx.stroke(path, with: .color(Color.zenithCyan.opacity(0.4)), style: StrokeStyle(lineWidth: 4, lineCap: .round))
                                
                                // 2. Radiant Subtle Core
                                ctx.opacity = 0.4 * lineGlowOpacity
                                ctx.stroke(path, with: .linearGradient(Gradient(colors: [Color.zenithCyan.opacity(0.4), Color.zenithCyan.opacity(0.2), Color.zenithCyan.opacity(0.4)]), startPoint: p1, endPoint: p2), style: StrokeStyle(lineWidth: 1.5, lineCap: .round))
                            }
                            
                            // Stars
                            for star in c.stars {
                                let p = point(for: star.normalizedPosition)
                                let r = star.isAnchor ? 7.0 : 4.5
                                let pulse = starPulse ? 1.4 : 1.0
                                
                                ctx.opacity = star.brightness * 0.2 * (starPulse ? 1.0 : 0.5)
                                ctx.fill(Path(ellipseIn: CGRect(x: p.x - r*5*pulse, y: p.y - r*5*pulse, width: r*10*pulse, height: r*10*pulse)), with: .color(Color.zenithCyan))
                                ctx.opacity = star.brightness
                                ctx.fill(Path(ellipseIn: CGRect(x: p.x-r, y: p.y-r, width: r*2, height: r*2)), with: .color(.white))
                            }
                        }
                        .frame(height: isPad ? size.height * 0.45 : size.height * 0.4)
                        .frame(maxWidth: .infinity)
                        .scaleEffect(constellationScale)
                        .opacity(constellationOpacity)

                        Spacer()

                        // ── BOTTOM: Fun Fact with Subtle Separator ──
                        if !c.funFact.isEmpty {
                            VStack(spacing: 16) { // More breathing room
                                // Thin horizontal gradient line
                                Rectangle()
                                    .fill(LinearGradient(
                                        colors: [.clear, Color.zenithCyan.opacity(0.4), .clear],
                                        startPoint: .leading, endPoint: .trailing
                                    ))
                                    .frame(height: 1.2)
                                    .padding(.horizontal, 60)
                                
                                Text("DID YOU KNOW?")
                                    .adaptiveFont(size: 11, weight: .black)
                                    .tracking(2.5)
                                    .foregroundStyle(Color.Gradients.subtitle)
                                
                                Text(c.funFact)
                                    .adaptiveFont(size: 18, weight: .medium)
                                    .foregroundStyle(Color.Gradients.body)
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(7)
                                    .padding(.horizontal, 50)
                            }
                            .padding(.bottom, 10)
                            .opacity(funFactOpacity)
                        }
                        
                        // Continue prompt
                        Text("TAP TO EXPLORE MYTHOLOGY")
                            .adaptiveFont(size: 11, weight: .bold)
                            .tracking(3)
                            .foregroundColor(.white.opacity(0.35))
                            .padding(.top, 32)
                            .padding(.bottom, isPad ? 60 : 40)
                            .opacity(continueOpacity)
                    }
                }
                
                // Back Button
                VStack {
                    HStack {
                        Button {
                            lightHaptic()
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                gameState.phase = .menu
                            }
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "chevron.left")
                                Text("Map")
                            }
                            .adaptiveFont(size: 14, weight: .bold)
                            .foregroundColor(.white.opacity(0.7))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(.ultraThinMaterial)
                            .clipShape(Capsule())
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 44)
                    Spacer()
                }
                .zIndex(20)
            }
            .contentShape(Rectangle())
            .onTapGesture {
                lightHaptic()
                withAnimation(.spring(response: 0.6, dampingFraction: 0.75)) {
                    gameState.phase = .mythology
                }
            }
        }
        .statusBarHidden(true)
        .onAppear { animateReveal() }
    }

    private func animateReveal() {
        withAnimation(.interstellarStandard) { bgDimmed = true }
        
        withAnimation(.easeOut(duration: 0.5)) { constellationOpacity = 1 }
        withAnimation(.spring(response: 1.6, dampingFraction: 0.75).delay(0.2)) {
            constellationScale = 1.0
        }
        
        withAnimation(.interstellarCinematic.delay(1.0)) { lineGlowOpacity = 1 }
        withAnimation(.easeInOut(duration: 3.0).repeatForever(autoreverses: true).delay(0.8)) {
            starPulse = true
        }
        
        withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(2.0)) {
            nameOpacity = 1; nameScale = 1.0
        }
        blinkName(count: 4, startDelay: 2.5)
        
        withAnimation(.interstellarStandard.delay(4.0)) { subtitleOpacity = 1 }
        withAnimation(.interstellarStandard.delay(4.8)) { funFactOpacity = 1 }
        withAnimation(.interstellarStandard.delay(5.8)) { continueOpacity = 1 }
    }
    
    private func blinkName(count: Int, startDelay: Double) {
        let blinkDuration = 0.15
        for i in 0..<count {
            let offTime = startDelay + Double(i) * (blinkDuration * 2)
            let onTime = offTime + blinkDuration
            DispatchQueue.main.asyncAfter(deadline: .now() + offTime) {
                withAnimation(.easeOut(duration: 0.05)) { nameBlink = false }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + onTime) {
                withAnimation(.easeOut(duration: 0.05)) { nameBlink = true }
            }
        }
    }
}
