import SwiftUI

// MARK: - Background Stars

struct BackgroundStarsView: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.04)) { tl in
            Canvas { ctx, size in
                let t = tl.date.timeIntervalSinceReferenceDate

                // 1. SUBTLE DUST LAYER (Very faint, static feel)
                for i in 0..<200 {
                    let seed = Double(i)
                    let x = frac(seed * 127.1) * size.width
                    let y = frac(seed * 311.7) * size.height
                    let r = 0.3 + frac(seed * 79.3) * 0.3
                    let a = 0.08 + 0.04 * sin(t * 0.2 + seed)
                    ctx.opacity = a
                    ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: r, height: r)),
                             with: .color(.white))
                }

                // 2. STANDARD TWINKLING STARS (Mid-layer)
                for i in 0..<150 {
                    let seed = Double(i + 1000)
                    let x = frac(seed * 43.7) * size.width
                    let y = frac(seed * 97.3) * size.height
                    let baseR = 0.5 + frac(seed * 33.1) * 0.8
                    
                    let twinkleSpeed = 0.3 + frac(seed * 7.7) * 0.5
                    let twinklePhase = frac(seed * 23.1) * .pi * 2
                    let twinkle = (sin(t * twinkleSpeed + twinklePhase) + 1.0) / 2.0
                    let alpha = 0.15 + 0.25 * twinkle
                    
                    ctx.opacity = alpha
                    ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: baseR, height: baseR)),
                             with: .color(.white))
                }

                // 3. BRIGHT HERO STARS (Foreground, slow pulsing glow)
                for i in 0..<60 {
                    let seed = Double(i + 5000)
                    let x = frac(seed * 91.3) * size.width
                    let y = frac(seed * 67.9) * size.height
                    let r = 1.8 + frac(seed * 12.5) * 1.2
                    
                    let pulse = (sin(t * 0.4 + seed) + 1.0) / 2.0
                    let alpha = 0.5 + 0.5 * pulse
                    
                    let color = frac(seed * 5.5) > 0.6 ? Color.zenithCyan : (frac(seed * 5.5) > 0.3 ? Color.zenithGold : .white)
                    
                    // Subtle glow aura
                    let glowOp = pulse * 0.15
                    ctx.opacity = glowOp
                    ctx.fill(Path(ellipseIn: CGRect(x: x - r*5, y: y - r*5, width: r*10, height: r*10)),
                             with: .color(color))
                    
                    // Core
                    ctx.opacity = alpha
                    ctx.fill(Path(ellipseIn: CGRect(x: x - r, y: y - r, width: r*2, height: r*2)),
                             with: .color(.white))
                }
                
                // 4. PLANETARIUM TWINKLERS (150-200 prominent, always-visible twinkling stars)
                for i in 0..<180 {
                    let seed = Double(i + 8000)
                    
                    let x = frac(seed * 11.3) * size.width
                    let y = frac(seed * 17.9) * size.height
                    let baseR = 2.5 + frac(seed * 3.3) * 3.5 // 2.5-6px prominent stars
                    
                    // Smooth continuous sinusoidal twinkle (always visible)
                    let twinkleSpeed = 0.8 + frac(seed * 12.1) * 1.5
                    let twinklePhase = frac(seed * 23.7) * .pi * 2
                    let twinkle = (sin(t * twinkleSpeed + twinklePhase) + 1.0) / 2.0
                    let alpha = 0.35 + 0.65 * twinkle // Range: 0.35 to 1.0 (always visible!)
                    
                    // Subtle color tints
                    let color: Color = frac(seed * 7.7) > 0.85 ? .zenithCyan : (frac(seed * 7.7) > 0.7 ? .zenithGold : .white)
                    
                    // Glowing halo around each star
                    let glowR = baseR * (1.5 + twinkle * 1.0) // Reduced halo size for Interstellar look
                    ctx.opacity = alpha * 0.15
                    ctx.fill(Path(ellipseIn: CGRect(x: x - glowR, y: y - glowR, width: glowR*2, height: glowR*2)),
                             with: .color(color))
                    
                    // Sharp diamond cross shape (4-point star)
                    let r = baseR * (0.7 + twinkle * 0.3)
                    ctx.opacity = alpha
                    
                    var path = Path()
                    path.move(to: CGPoint(x: x, y: y - r))
                    path.addLine(to: CGPoint(x: x + 0.5, y: y - r/3)) // Sharp center
                    path.addLine(to: CGPoint(x: x + r, y: y))
                    path.addLine(to: CGPoint(x: x + 0.5, y: y + r/3))
                    path.addLine(to: CGPoint(x: x, y: y + r))
                    path.addLine(to: CGPoint(x: x - 0.5, y: y + r/3))
                    path.addLine(to: CGPoint(x: x - r, y: y))
                    path.addLine(to: CGPoint(x: x - 0.5, y: y - r/3))
                    path.closeSubpath()
                    
                    ctx.fill(path, with: .color(color))
                }
            }
        }
    }
    private func frac(_ v: Double) -> Double { (v * 100).truncatingRemainder(dividingBy: 1.0).magnitude }
}

// MARK: - Nebula

struct NebulaView: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.05)) { tl in
            Canvas { ctx, size in
                let t = tl.date.timeIntervalSinceReferenceDate
                let nebulae: [(Color, Double, Double, Double, Double)] = [
                    (Color(red: 0.3, green: 0.15, blue: 0.6), 0.25, 0.20, 200, 0.04),
                    (Color(red: 0.15, green: 0.25, blue: 0.55), 0.70, 0.35, 180, 0.03),
                    (Color(red: 0.6, green: 0.2, blue: 0.3), 0.50, 0.65, 220, 0.025),
                    (Color(red: 0.1, green: 0.3, blue: 0.5), 0.85, 0.55, 160, 0.02),
                ]
                for (idx, (color, xFrac, yFrac, radius, alpha)) in nebulae.enumerated() {
                    let drift = sin(t * 0.05 + Double(idx) * 1.5) * 15
                    let cx = xFrac * size.width + drift
                    let cy = yFrac * size.height + cos(t * 0.04 + Double(idx)) * 10
                    let r = radius + sin(t * 0.03 + Double(idx) * 2) * 20
                    ctx.opacity = alpha + 0.005 * sin(t * 0.1 + Double(idx) * 3)
                    ctx.fill(Path(ellipseIn: CGRect(x: cx - r, y: cy - r*0.6, width: r*2, height: r*1.2)),
                             with: .color(color))
                }
            }
        }
        .blur(radius: 50)
        .blendMode(.screen)
    }
}

// MARK: - Milky Way (Procedural Canvas)

struct MilkyWayView: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.05)) { tl in
            Canvas { ctx, size in
                let t = tl.date.timeIntervalSinceReferenceDate
                let bandHeight = size.height * 0.25
                let centerY = size.height * 0.35
                let tilt = 0.2

                for i in 0..<500 {
                    let seed = Double(i)
                    let progress = frac(seed * 17.3)
                    let x = progress * size.width
                    let baseY = centerY + x * tilt - size.width * tilt * 0.5
                    let scatter = (frac(seed * 47.1) - 0.5) * bandHeight
                    let y = baseY + scatter

                    let distFromCenter = abs(scatter) / (bandHeight * 0.5)
                    let edgeFalloff = max(0, 1.0 - distFromCenter)
                    let r = (0.3 + frac(seed * 91.1) * 0.5) * edgeFalloff
                    let alpha = (0.03 + frac(seed * 13.3) * 0.04) * edgeFalloff
                    let twinkle = 1.0 + 0.3 * sin(t * (0.1 + frac(seed * 3.7) * 0.2) + seed)

                    let colorSeed = frac(seed * 7.3)
                    let color: Color = colorSeed > 0.8 ? .zenithCyan.opacity(0.5) :
                                       colorSeed > 0.6 ? .zenithPurple.opacity(0.4) : .white

                    ctx.opacity = alpha * twinkle
                    ctx.fill(Path(ellipseIn: CGRect(x: x - r, y: y - r, width: r*2, height: r*2)),
                             with: .color(color))
                }
            }
        }
        .blur(radius: 3)
        .blendMode(.screen)
    }
    private func frac(_ v: Double) -> Double { (v * 100).truncatingRemainder(dividingBy: 1.0).magnitude }
}

struct ShootingStarsView: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.02)) { tl in
            Canvas { ctx, size in
                let t = tl.date.timeIntervalSinceReferenceDate
                for i in 0..<3 { 
                    let seed = Double(i)
                    let period = 5.0 // Constant 5 second interval
                    // Offset each seed so they are staggered
                    let p = ((t + seed * 1.6) / period).truncatingRemainder(dividingBy: 1.0)
                    guard p < 0.20 else { continue } // slightly longer duration visible
                    let nP = p / 0.20
                    
                    let startX = (0.1 + frac(seed * 31.7) * 0.8) * size.width
                    let startY = (0.05 + frac(seed * 17.3) * 0.3) * size.height
                    let x = startX + nP * 350 // travel further
                    let y = startY + nP * 180
                    
                    let tailLen = 140.0 * (1.0 - pow(nP, 2)) // tail compresses as it fades
                    
                    // Draw beautiful tail (gradient effect simulated with lines)
                    for j in 0..<15 {
                        let f = Double(j) / 15.0
                        let tx = x - f * tailLen * 0.86
                        let ty = y - f * tailLen * 0.5
                        let alpha = (1.0 - f) * (1.0 - nP)
                        ctx.opacity = alpha * 0.7
                        ctx.fill(Path(ellipseIn: CGRect(x: tx - 1.5, y: ty - 1.5, width: 3, height: 3)), with: .color(.white))
                    }
                    
                    // Core intense bright dot
                    ctx.opacity = (1 - nP)
                    ctx.fill(Path(ellipseIn: CGRect(x: x-2.5, y: y-2.5, width: 5, height: 5)), with: .color(.white))
                    ctx.opacity = (1 - nP) * 0.5
                    ctx.fill(Path(ellipseIn: CGRect(x: x-5, y: y-5, width: 10, height: 10)), with: .color(.zenithCyan))
                }
            }
        }
    }
    private func frac(_ v: Double) -> Double { (v * 100).truncatingRemainder(dividingBy: 1.0).magnitude }
}

struct AuroraView: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.04)) { tl in
            Canvas { ctx, size in
                let t = tl.date.timeIntervalSinceReferenceDate
                let bands: [(Color, Double, Double)] = [
                    (Color(red: 0.0, green: 1.0, blue: 0.55), 0.45, 0.08),
                    (Color(red: 0.0, green: 0.85, blue: 0.9), 0.35, 0.13),
                    (Color(red: 0.35, green: 0.55, blue: 1.0), 0.30, 0.19),
                    (Color(red: 0.6,  green: 0.3,  blue: 0.9), 0.25, 0.25),
                ]
                for (idx, (color, baseOp, yFrac)) in bands.enumerated() {
                    let baseY = size.height * yFrac
                    var path = Path()
                    path.move(to: CGPoint(x: 0, y: baseY))
                    for step in 0...50 {
                        let prog = Double(step) / 50.0
                        let x = prog * size.width
                        let phase = x / size.width * .pi * 3.5
                        let y = baseY + 40 * sin(phase + t * 0.35 + Double(idx) * 0.8)
                        path.addLine(to: CGPoint(x: x, y: y))
                    }
                    path.addLine(to: CGPoint(x: size.width, y: 0))
                    path.addLine(to: CGPoint(x: 0, y: 0))
                    path.closeSubpath()
                    let op = baseOp + 0.04 * sin(t * 0.5 + Double(idx))
                    ctx.fill(path, with: .color(color.opacity(op)))
                }
            }
        }
        .blur(radius: 22)
        .blendMode(.screen)
    }
}

struct VignetteView: View {
    var body: some View {
        GeometryReader { geo in
            RadialGradient(
                colors: [.clear, .black.opacity(0.35)], // Reduced opacity to avoid "partition" look
                center: .center,
                startRadius: geo.size.width * 0.4,
                endRadius: geo.size.width * 1.2 // Pushed out further
            )
            .ignoresSafeArea()
        }
    }
}

struct NightSkyView: View {
    var showAurora: Bool = false
    @State private var animateGalaxy: Bool = false

    var body: some View {
        ZStack {
            // Refined background gradient
            LinearGradient(colors: [.spaceDeepest, .spaceDeep, .spaceMid, .spaceLight], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            NebulaView()
            MilkyWayView()
            
            // Interstellar Gravitational Lens / Galactic Core Glow
            GeometryReader { geo in
                ZStack {
                    Ellipse()
                        .fill(RadialGradient(colors: [Color.zenithCyan.opacity(0.12), .clear], center: .center, startRadius: geo.size.width * 0.1, endRadius: geo.size.width * 0.8))
                        .frame(width: geo.size.width * 1.5, height: geo.size.height * 0.6)
                        .rotationEffect(.degrees(-15))
                        .offset(x: geo.size.width * 0.1, y: geo.size.height * 0.2)
                        .opacity(animateGalaxy ? 1.0 : 0.6)

                    // Sharp lens curve
                    Path { path in
                        path.move(to: CGPoint(x: -geo.size.width * 0.2, y: geo.size.height * 0.4))
                        path.addQuadCurve(to: CGPoint(x: geo.size.width * 1.2, y: geo.size.height * 0.7),
                                          control: CGPoint(x: geo.size.width * 0.5, y: geo.size.height * 0.2))
                    }
                    .stroke(LinearGradient(colors: [.clear, Color.zenithCyan.opacity(0.3), .clear], startPoint: .leading, endPoint: .trailing), lineWidth: 1.5)
                    .blur(radius: 1)
                }
            }
            .ignoresSafeArea()
            .blendMode(.screen)

            ShootingStarsView()
            BackgroundStarsView()
            VignetteView()

            if showAurora {
                AuroraView()
                    .frame(height: geo.size.height * 0.45)
                    .frame(maxHeight: .infinity, alignment: .top)
                    .transition(.opacity)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 15.0).repeatForever(autoreverses: true)) {
                animateGalaxy = true
            }
        }
    }
}
