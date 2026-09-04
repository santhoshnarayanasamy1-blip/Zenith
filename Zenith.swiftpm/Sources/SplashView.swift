import SwiftUI

struct SplashView: View {
    let gameState: GameState
    @State private var bgOpacity: Double = 0
    @State private var titleOpacity: Double = 0
    @State private var titleScale: Double = 0.7
    @State private var subtitleOpacity: Double = 0
    @State private var sparkleOpacity: Double = 0
    @State private var sparkleRotation: Double = -45
    @State private var buttonOpacity: Double = 0
    @State private var missionOpacity: Double = 0
    @State private var buttonPressed: Bool = false
    @State private var glowScale: Double = 1.0
    @State private var shootingStarOffset: CGFloat = -200
    @State private var shootingStarOpacity: Double = 0

    var body: some View {
        GeometryReader { splashGeo in
            ZStack {
                NightSkyView(showAurora: false)
                    .opacity(bgOpacity)

                // Cinematic Event Horizon Glow
                ZStack {
                    Ellipse()
                        .fill(RadialGradient(colors: [Color.zenithCyan.opacity(0.3 * glowScale), .clear], center: .center, startRadius: 10, endRadius: splashGeo.size.width * 0.7))
                        .frame(width: splashGeo.size.width * 1.5, height: 100)
                        .blur(radius: 30)
                        .position(x: splashGeo.size.width / 2, y: splashGeo.size.height * 0.45)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [.clear, Color.zenithPurple.opacity(0.4 * glowScale), .clear], startPoint: .leading, endPoint: .trailing))
                        .frame(height: 3)
                        .blur(radius: 2)
                        .position(x: splashGeo.size.width / 2, y: splashGeo.size.height * 0.45)
                }
                .opacity(titleOpacity)

                // Shooting star
                ShootingStarView(offset: shootingStarOffset, opacity: shootingStarOpacity)

                VStack(spacing: 18) {
                    Spacer()

                    // Slow-rotating sparkle constellation
                    HStack(spacing: 22) {
                        Image(systemName: "sparkle").font(.system(size: 13, weight: .thin))
                        Image(systemName: "star.fill").font(.system(size: 15))
                        Image(systemName: "sparkle").font(.system(size: 13, weight: .thin))
                    }
                    .foregroundStyle(LinearGradient(colors: [Color.zenithCyan, Color.zenithGold, Color.zenithCyan],
                                                   startPoint: .leading, endPoint: .trailing))
                    .opacity(sparkleOpacity)
                    .rotationEffect(.degrees(sparkleRotation))

                    // ── TITLE & SUBTITLE ──
                    VStack(spacing: 12) {
                        Text("ZENITH")
                            .adaptiveFont(size: 110, weight: .black)
                            .tracking(12)
                            .foregroundStyle(Color.Gradients.title)
                            .shadow(color: .white.opacity(0.15), radius: 10)
                            .scaleEffect(titleScale)
                        
                        Text("NIGHT SKY ATLAS")
                            .adaptiveFont(size: 20, weight: .bold)
                            .tracking(6)
                            .foregroundStyle(Color.Gradients.subtitle)
                            .opacity(subtitleOpacity)
                    }
                    .offset(y: -40)

                    Spacer()

                    // Mission text
                    Text("Master the patterns of the northern night sky")
                        .adaptiveFont(size: 15, weight: .medium)
                        .foregroundColor(.white.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .opacity(missionOpacity)

                    // Begin button
                    Button {
                        lightHaptic()
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { buttonPressed = true }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.65)) { buttonPressed = false }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                                withAnimation(.easeInOut(duration: 0.8)) { // Cinematic fade
                                    if !gameState.hasCompletedTutorial {
                                        gameState.startTutorial()
                                    } else {
                                        gameState.phase = .menu
                                    }
                                }
                            }
                        }
                    } label: {
                        Text("BEGIN JOURNEY")
                            .adaptiveFont(size: 16, weight: .black)
                            .tracking(2)
                            .foregroundColor(.black)
                            .padding(.horizontal, 48)
                            .padding(.vertical, 18)
                            .background(
                                Capsule().fill(.white)
                                    .shadow(color: .zenithCyan.opacity(0.4), radius: 15, y: 5)
                            )
                            .overlay(
                                Capsule().stroke(Color.zenithCyan.opacity(0.3), lineWidth: 1)
                            )
                    }
                    .opacity(buttonOpacity)
                    .scaleEffect(buttonPressed ? 0.94 : 1.0)
                    .padding(.bottom, 60)
                }
            }
            .onAppear { runAnimations(width: splashGeo.size.width) }
        }
    }

    private func runAnimations(width: CGFloat) {
        withAnimation(.easeInOut(duration: 1.4).delay(0.3)) { bgOpacity = 1 }
        withAnimation(.spring(response: 0.9, dampingFraction: 0.58).delay(1.0)) {
            titleOpacity = 1; titleScale = 1.0
        }
        withAnimation(.easeOut(duration: 0.9).delay(2.0)) { subtitleOpacity = 1 }
        withAnimation(.easeOut(duration: 0.8).delay(2.5)) {
            sparkleOpacity = 1
            sparkleRotation = 0
        }
        // Continuous slow rotation after reveal
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) {
            withAnimation(.linear(duration: 12).repeatForever(autoreverses: false)) {
                sparkleRotation = 360
            }
        }
        withAnimation(.easeOut(duration: 0.6).delay(3.0)) { missionOpacity = 1 }
        withAnimation(.easeOut(duration: 0.8).delay(3.4)) { buttonOpacity = 1 }
        // Subtle glow pulse
        withAnimation(.easeInOut(duration: 2.5).repeatForever(autoreverses: true).delay(3.0)) {
            glowScale = 1.4
        }
        // Shooting star
        triggerShootingStar(width: width)
    }
    
    private func triggerShootingStar(width: CGFloat) {
        let delay = Double.random(in: 4.0...8.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            shootingStarOffset = -200
            shootingStarOpacity = 1
            withAnimation(.easeIn(duration: 1.2)) {
                shootingStarOffset = width + 200
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.easeOut(duration: 0.4)) {
                    shootingStarOpacity = 0
                }
            }
            // Repeat
            triggerShootingStar(width: width)
        }
    }
}

// MARK: - Shooting Star

struct ShootingStarView: View {
    let offset: CGFloat
    let opacity: Double
    
    var body: some View {
        Canvas { ctx, size in
            let y = size.height * 0.2
            let x = offset
            
            // Tail gradient
            let tailLen: CGFloat = 80
            for i in 0..<20 {
                let frac = CGFloat(i) / 20.0
                let tx = x - frac * tailLen
                let ty = y + frac * tailLen * 0.3
                let alpha = (1.0 - Double(frac)) * 0.6
                let r = (1.0 - frac) * 2.0 + 0.5
                ctx.opacity = alpha * opacity
                ctx.fill(Path(ellipseIn: CGRect(x: tx - r, y: ty - r, width: r*2, height: r*2)),
                         with: .color(.white))
            }
            
            // Head
            ctx.opacity = opacity
            ctx.fill(Path(ellipseIn: CGRect(x: x - 2, y: y - 2, width: 4, height: 4)),
                     with: .color(.white))
        }
        .allowsHitTesting(false)
    }
}
