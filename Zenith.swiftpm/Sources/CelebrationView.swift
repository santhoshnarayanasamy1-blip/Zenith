import SwiftUI

// MARK: - Scene Views

struct NorthernLightsScene: View {
    let trees: [(x: Double, height: Double, row: Int)] = {
        var t: [(Double, Double, Int)] = []
        for row in 0..<3 {
            let count = 8 + row * 4
            for i in 0..<count {
                t.append((Double(i) / Double(count), Double.random(in: 80...160) * (1.0 - Double(row) * 0.2), row))
            }
        }
        return t
    }()

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height
            ZStack {
                LinearGradient(colors: [.spaceDeepest, .spaceDeep], startPoint: .top, endPoint: .bottom)
                BackgroundStarsView()

                auroraLayer(height: h)
                forestLayer(size: geo.size)
            }
        }
    }

    private func auroraLayer(height: CGFloat) -> some View {
        TimelineView(.animation) { tl in
            Canvas { ctx, size in
                let t = tl.date.timeIntervalSinceReferenceDate
                let auroraColors: [(Color, Double)] = [
                    (Color(red: 0.0, green: 0.8, blue: 0.4), 0.22),
                    (Color(red: 0.0, green: 0.9, blue: 0.7), 0.18),
                    (Color(red: 0.3, green: 0.7, blue: 0.9), 0.15),
                    (Color(red: 0.5, green: 0.4, blue: 0.9), 0.20)
                ]
                for (idx, (color, opacity)) in auroraColors.enumerated() {
                    let baseY = size.height * (0.05 + Double(idx) * 0.08)
                    var path = Path()
                    path.move(to: CGPoint(x: 0, y: baseY))
                    for i in 0...60 {
                        let progress = Double(i) / 60.0
                        let x = progress * size.width
                        let phase = x / size.width * .pi * 4
                        let timeOffset = t / 6
                        let y = baseY + 30 * sin(phase + timeOffset)
                        path.addLine(to: CGPoint(x: x, y: y))
                    }
                    path.addLine(to: CGPoint(x: size.width, y: 0))
                    path.addLine(to: CGPoint(x: 0, y: 0))
                    path.closeSubpath()
                    ctx.fill(path, with: .color(color.opacity(opacity)))
                }
            }
            .blur(radius: 30)
            .blendMode(.screen)
            .frame(height: height * 0.65)
        }
    }

    private func forestLayer(size: CGSize) -> some View {
        Canvas { ctx, size in
            for tree in trees {
                let tx = tree.x * size.width
                let ty = size.height - tree.height * (1.0 - Double(tree.row) * 0.15)
                var path = Path()
                path.move(to: CGPoint(x: tx, y: ty))
                path.addLine(to: CGPoint(x: tx - 18 + Double(tree.row) * 4, y: size.height))
                path.addLine(to: CGPoint(x: tx + 18 - Double(tree.row) * 4, y: size.height))
                path.closeSubpath()
                ctx.fill(path, with: .color(.black))
            }
        }
        .frame(width: size.width, height: size.height)
    }
}

struct ArcticFjordScene: View {
    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height
            ZStack {
                LinearGradient(colors: [.spaceDeepest, .spaceDeep], startPoint: .top, endPoint: .bottom)
                BackgroundStarsView()
                MilkyWayView()

                Canvas { ctx, size in
                    var path = Path()
                    let my = size.height * 0.55
                    path.move(to: CGPoint(x: 0, y: my + 20))
                    path.addLine(to: CGPoint(x: size.width * 0.15, y: my - 40))
                    path.addLine(to: CGPoint(x: size.width * 0.3, y: my + 10))
                    path.addLine(to: CGPoint(x: size.width * 0.5, y: my - 60))
                    path.addLine(to: CGPoint(x: size.width * 0.7, y: my - 20))
                    path.addLine(to: CGPoint(x: size.width * 0.85, y: my - 50))
                    path.addLine(to: CGPoint(x: size.width, y: my + 10))
                    path.addLine(to: CGPoint(x: size.width, y: size.height * 0.65))
                    path.addLine(to: CGPoint(x: 0, y: size.height * 0.65))
                    path.closeSubpath()
                    ctx.fill(path, with: .color(Color(red: 0.05, green: 0.05, blue: 0.1)))
                }

                // Galactic Core (New)
                RadialGradient(colors: [Color.zenithPurple.opacity(0.3), .clear], center: .center, startRadius: 0, endRadius: 300)
                    .blendMode(.screen)
                    .offset(y: -100)

                // Detailed Milky Way Texture (Procedural)
                TimelineView(.animation) { tl in
                     let t = tl.date.timeIntervalSinceReferenceDate
                     Canvas { ctx, size in
                         let bandHeight = size.height * 0.4
                         let centerY = size.height * 0.3
                         
                         for i in 0..<300 {
                             let seed = Double(i)
                             let x = (Double(i) * 13.5).truncatingRemainder(dividingBy: size.width)
                             let yBase = centerY + sin(x * 0.01 + seed) * 40
                             let yScatter = (Double(i) * 29.3).truncatingRemainder(dividingBy: bandHeight) - bandHeight/2
                             let y = yBase + yScatter
                             
                             let r = Double.random(in: 1...2.5)
                             let a = 0.1 + 0.3 * sin(t * 0.5 + seed)
                             
                             let col = i % 3 == 0 ? Color.zenithPurple : (i % 2 == 0 ? Color.zenithBlue : .white)
                             
                             ctx.opacity = a
                             ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: r, height: r)), with: .color(col))
                         }
                     }
                }

                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 0.02, green: 0.04, blue: 0.12), .black],
                                         startPoint: .top, endPoint: .bottom))
                    .frame(height: h * 0.35)
                    .frame(maxHeight: .infinity, alignment: .bottom)

                TimelineView(.animation) { tl in
                    Canvas { ctx, size in
                        let t = tl.date.timeIntervalSinceReferenceDate
                        for i in 0..<20 {
                            let x = Double(i) / 20.0 * size.width + sin(t + Double(i)) * 3
                            let startY = size.height * 0.65
                            let endY = size.height * 0.95
                            var path = Path()
                            path.move(to: CGPoint(x: x, y: startY))
                            path.addLine(to: CGPoint(x: x, y: endY))
                            ctx.stroke(path, with: .color(.white.opacity(0.08 + 0.04 * sin(t * 2 + Double(i)))),
                                       style: StrokeStyle(lineWidth: 1))
                        }
                    }
                }
            }
        }
    }
}

struct FrozenTundraScene: View {
    @State private var glowScale: Double = 1.0

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width, h = geo.size.height
            ZStack {
                LinearGradient(colors: [.spaceDeepest, .spaceDeep], startPoint: .top, endPoint: .bottom)
                BackgroundStarsView()

                ZStack {
                    Circle().fill(.white.opacity(0.1)).frame(width: 200, height: 200).scaleEffect(glowScale)
                    Circle().fill(.white.opacity(0.2)).frame(width: 120, height: 120).scaleEffect(glowScale)
                    Circle().fill(.white.opacity(0.6)).frame(width: 60, height: 60)
                    Circle().fill(.white).frame(width: 80, height: 80)
                }
                .position(x: w * 0.65, y: h * 0.3)
                .onAppear {
                    withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) { glowScale = 1.15 }
                }

                LinearGradient(colors: [.white, Color(red: 0.7, green: 0.85, blue: 1.0)],
                               startPoint: .top, endPoint: .bottom)
                    .frame(height: h * 0.35)
                    .frame(maxHeight: .infinity, alignment: .bottom)

                Ellipse()
                    .fill(Color(red: 0.5, green: 0.7, blue: 1.0).opacity(0.15))
                    .frame(width: 200, height: 30)
                    .position(x: w * 0.5, y: h * 0.68)
                    .blur(radius: 10)
            }
        }
    }
}

struct MountainSummitScene: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width, h = geo.size.height
            ZStack {
                LinearGradient(colors: [.spaceDeepest, .spaceDeep], startPoint: .top, endPoint: .bottom)

                Canvas { ctx, size in
                    for _ in 0..<200 {
                        let x = Double.random(in: 0...1) * size.width
                        let y = Double.random(in: 0...0.7) * size.height
                        let r = Double.random(in: 0.5...2.0)
                        let a = Double.random(in: 0.4...1.0)
                        ctx.fill(Path(ellipseIn: CGRect(x: x-r, y: y-r, width: r*2, height: r*2)),
                                 with: .color(.white.opacity(a)))
                    }
                }

                TimelineView(.animation) { tl in
                    Canvas { ctx, size in
                        let t = tl.date.timeIntervalSinceReferenceDate
                        let p = (t / 6).truncatingRemainder(dividingBy: 1.0)
                        let sx = size.width * 0.9 - p * 300
                        let sy = size.height * 0.1 + p * 100
                        var path = Path()
                        path.move(to: CGPoint(x: sx, y: sy))
                        path.addLine(to: CGPoint(x: sx + 80, y: sy - 40))
                        ctx.stroke(path, with: .color(.white.opacity(max(0, 1 - p * 3))),
                                   style: StrokeStyle(lineWidth: 1.5))
                    }
                }

                Ellipse()
                    .fill(Color(red: 1.0, green: 0.6, blue: 0.2).opacity(0.08))
                    .frame(width: w * 0.8, height: 60)
                    .blur(radius: 20)
                    .position(x: w * 0.5, y: h * 0.62)

                Canvas { ctx, size in
                    var path = Path()
                    path.move(to: CGPoint(x: 0, y: size.height))
                    path.addLine(to: CGPoint(x: size.width * 0.1, y: size.height * 0.7))
                    path.addLine(to: CGPoint(x: size.width * 0.3, y: size.height * 0.55))
                    path.addLine(to: CGPoint(x: size.width * 0.5, y: size.height * 0.38))
                    path.addLine(to: CGPoint(x: size.width * 0.7, y: size.height * 0.52))
                    path.addLine(to: CGPoint(x: size.width * 0.9, y: size.height * 0.65))
                    path.addLine(to: CGPoint(x: size.width, y: size.height))
                    path.closeSubpath()
                    ctx.fill(path, with: .color(.black))
                }
            }
        }
    }
}

struct BorealForestScene: View {
    @State private var fireScale: Double = 1.0

    let leftTrees: [(x: Double, h: Double)] = (0..<12).map { i in
        (Double(i) / 12.0 * 0.22, Double.random(in: 100...200))
    }
    let rightTrees: [(x: Double, h: Double)] = (0..<12).map { i in
        (0.78 + Double(i) / 12.0 * 0.22, Double.random(in: 100...200))
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width, h = geo.size.height
            ZStack {
                LinearGradient(colors: [.spaceDeepest, .spaceDeep], startPoint: .top, endPoint: .bottom)
                BackgroundStarsView()

                AuroraView()
                    .frame(width: w * 0.6)
                    .position(x: w * 0.5, y: h * 0.2)
                    .clipped()

                Canvas { ctx, size in
                    func drawTrees(_ trees: [(x: Double, h: Double)]) {
                        for tree in trees {
                            let tx = tree.x * size.width
                            let ty = size.height - tree.h
                            var path = Path()
                            path.move(to: CGPoint(x: tx, y: ty))
                            path.addLine(to: CGPoint(x: tx - 15, y: size.height))
                            path.addLine(to: CGPoint(x: tx + 15, y: size.height))
                            path.closeSubpath()
                            ctx.fill(path, with: .color(.black))
                        }
                    }
                    drawTrees(leftTrees)
                    drawTrees(rightTrees)
                }

                ZStack {
                    Circle()
                        .fill(Color(red: 1.0, green: 0.4, blue: 0.1).opacity(0.3))
                        .frame(width: 40, height: 40)
                        .blur(radius: 20)
                        .scaleEffect(fireScale)
                    Circle()
                        .fill(Color(red: 1.0, green: 0.6, blue: 0.1))
                        .frame(width: 16, height: 16)
                        .scaleEffect(fireScale)
                }
                .position(x: w * 0.5, y: h * 0.82)
                .onAppear {
                    withAnimation(.easeInOut(duration: 0.4).repeatForever(autoreverses: true)) { fireScale = 1.2 }
                }
            }
        }
    }
}

// MARK: - RewardSceneryView

struct RewardSceneryView: View {
    let gameState: GameState
    @State private var sceneOpacity: Double = 0
    @State private var textOpacity: Double = 0

    var body: some View {
        ZStack {
            Group {
                switch gameState.currentScenery {
                case .northernLights:  NorthernLightsScene()
                case .arcticFjord:     ArcticFjordScene()
                case .frozenTundra:    FrozenTundraScene()
                case .mountainSummit:  MountainSummitScene()
                case .borealForest:    BorealForestScene()
                }
            }
            .ignoresSafeArea()
            .opacity(sceneOpacity)

            VStack {
                Text("Beautiful work. The sky is yours.")
                    .adaptiveFont(size: 22, weight: .bold)
                    .foregroundStyle(Color.Gradients.title)
                    .multilineTextAlignment(.center)
                    .shadow(color: .black.opacity(0.8), radius: 8)
                    .padding(.horizontal, 40)
                    .opacity(textOpacity)
                    .padding(.top, isPad ? 140 : 100)
                Spacer()
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { returnToMenu() }
        .onAppear {
            withAnimation(.interstellarStandard) { sceneOpacity = 1 }
            withAnimation(.interstellarElegant.delay(0.8)) { textOpacity = 1 }
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { returnToMenu() }
        }
    }
    
    private func returnToMenu() {
        withAnimation(.interstellarStandard) {
            sceneOpacity = 0
            textOpacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            withAnimation(.interstellarStandard) { gameState.phase = .menu }
        }
    }
}

// MARK: - Final Completion View

struct FinalCompletionView: View {
    let gameState: GameState
    @State private var emojiRotation: Double = -180
    @State private var emojiScale: Double = 0.3
    @State private var titleOpacity: Double = 0
    @State private var subtitleOpacity: Double = 0
    @State private var buttonOpacity: Double = 0
    @State private var burstActive: Bool = false

    var body: some View {
        ZStack {
            NightSkyView(showAurora: true)

            if burstActive {
                CompletionBurstView().ignoresSafeArea()
            }

            VStack(spacing: 24) {
                Spacer()

                ZStack {
                    // Golden star glow
                    Circle()
                        .fill(RadialGradient(
                            colors: [Color.zenithGold.opacity(0.4), .clear],
                            center: .center, startRadius: 0, endRadius: 80
                        ))
                        .frame(width: 160, height: 160)
                    
                    // Custom golden star
                    Canvas { ctx, size in
                        let center = CGPoint(x: size.width/2, y: size.height/2)
                        let outerR = size.width * 0.4
                        let innerR = outerR * 0.38
                        var path = Path()
                        for i in 0..<10 {
                            let angle = Double(i) * .pi / 5.0 - .pi / 2.0
                            let r = i % 2 == 0 ? outerR : innerR
                            let pt = CGPoint(x: center.x + cos(angle) * r, y: center.y + sin(angle) * r)
                            if i == 0 { path.move(to: pt) } else { path.addLine(to: pt) }
                        }
                        path.closeSubpath()
                        ctx.fill(path, with: .color(Color.zenithGold))
                        ctx.stroke(path, with: .color(.white.opacity(0.5)), lineWidth: 1)
                    }
                    .frame(width: 120, height: 120)
                }
                    .rotation3DEffect(.degrees(emojiRotation), axis: (x: 0, y: 1, z: 0))
                    .scaleEffect(emojiScale)
                    .shadow(color: .zenithGold.opacity(0.6), radius: 20)
                    .shadow(color: .zenithGold.opacity(0.3), radius: 40)

                Text("MASTER OF THE NIGHT")
                    .adaptiveFont(size: 52, weight: .black)
                    .foregroundStyle(Color.Gradients.title)
                    .shadow(color: Color.white.opacity(0.15), radius: 10)
                    .opacity(titleOpacity)
                
                Text("YOUR JOURNEY IS COMPLETE")
                    .adaptiveFont(size: 14, weight: .black)
                    .tracking(6)
                    .foregroundStyle(Color.Gradients.subtitle)
                    .opacity(titleOpacity)
                
                Text("You have discovered all 19 constellations\nof the northern night sky.")
                    .adaptiveFont(size: 22, weight: .medium)
                    .foregroundStyle(Color.Gradients.body)
                    .multilineTextAlignment(.center)
                    .opacity(subtitleOpacity)

                Spacer()

                Button {
                    lightHaptic()
                    gameState.resetAll()
                } label: {
                    Text("Explore Again")
                        .adaptiveFont(size: 18, weight: .semibold)
                        .foregroundColor(.black)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 16)
                        .background(Capsule().fill(.white))
                        .overlay(
                            Capsule().stroke(
                                LinearGradient(colors: [.zenithCyan, .zenithBlue, .zenithPurple],
                                               startPoint: .leading, endPoint: .trailing),
                                lineWidth: 1.5
                            )
                        )
                        .shadow(color: .zenithCyan.opacity(0.5), radius: 10)
                }
                .opacity(buttonOpacity)
                .padding(.bottom, isPad ? 80 : 60)
            }
        }
        .onAppear {
            burstActive = true
            successHaptic()
            withAnimation(.interstellarStandard) { emojiRotation = 0 }
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.3)) { emojiScale = 1.0 }
            withAnimation(.interstellarStandard.delay(1.2)) { titleOpacity = 1 }
            withAnimation(.interstellarStandard.delay(2.0)) { subtitleOpacity = 1 }
            withAnimation(.interstellarStandard.delay(2.8)) { buttonOpacity = 1 }
        }
    }
}
