import SwiftUI

struct ConstellationBoardView: View {
    let gameState: GameState
    @State private var fromStarIndex: Int? = nil
    @State private var dragCurrent: CGPoint? = nil
    @State private var snapTarget: Int? = nil
    
    // 150 dedicated stars for the board background
    private let localStars: [CGPoint] = (0..<150).map { _ in
        CGPoint(x: Double.random(in: 0...1), y: Double.random(in: 0...1))
    }

    var body: some View {
        GeometryReader { geo in
            let size = geo.size
            let t = Date().timeIntervalSinceReferenceDate

            if let c = gameState.currentConstellation {
                let layout = calculateLayout(for: c, size: size)

                ZStack {
                    // ── BACKGROUND DEPTH: 150 Local Twinklers ──
                    TimelineView(.animation(minimumInterval: 0.05)) { _ in
                        Canvas { ctx, canvasSize in
                            let w = canvasSize.width
                            let h = canvasSize.height
                            let now = Date().timeIntervalSinceReferenceDate
                            
                            for (i, starPos) in localStars.enumerated() {
                                let x = starPos.x * w
                                let y = starPos.y * h
                                let seed = Double(i)
                                let twinkle = 0.3 + 0.7 * (sin(now * (0.8 + seed * 0.5) + seed) + 1.0) / 2.0
                                let r = 0.8 + (seed.truncatingRemainder(dividingBy: 1.2))
                                
                                ctx.opacity = twinkle * 0.4
                                ctx.fill(Path(ellipseIn: CGRect(x: x-r, y: y-r, width: r*2, height: r*2)), with: .color(.white))
                            }
                        }
                    }
                    .ignoresSafeArea()
                    // 0. Structural reference silhouette (Guided Mode)
                    if gameState.isInGuidedMode && !gameState.showCompletionBurst {
                        ForEach(c.validConnections.indices, id: \.self) { i in
                            let conn = c.validConnections[i]
                            Path { p in
                                p.move(to: starPos(conn.0, c: c, size: size, layout: layout))
                                p.addLine(to: starPos(conn.1, c: c, size: size, layout: layout))
                            }
                            .stroke(Color.white.opacity(0.07), lineWidth: 4)
                        }
                        .transition(.opacity)
                    }

                    // Ghost hint lines
                    if gameState.showHint {
                        ForEach(c.validConnections.indices, id: \.self) { i in
                            let conn = c.validConnections[i]
                            let fromConnected = gameState.isStarConnected(conn.0)
                            let toConnected = gameState.isStarConnected(conn.1)
                            if (fromConnected && !toConnected) || (!fromConnected && toConnected) {
                                GhostHintView(
                                    from: starPos(conn.0, c: c, size: size, layout: layout),
                                    to: starPos(conn.1, c: c, size: size, layout: layout)
                                )
                            }
                        }
                    }

                    // Drawn connections
                    ForEach(gameState.drawnConnections) { conn in
                        ConnectionLineView(
                            from: starPos(conn.fromIndex, c: c, size: size, layout: layout),
                            to: starPos(conn.toIndex, c: c, size: size, layout: layout)
                        )
                    }

                    // Trailing drag line
                    if let from = fromStarIndex, let current = dragCurrent {
                        Path { p in
                            p.move(to: starPos(from, c: c, size: size, layout: layout))
                            p.addLine(to: current)
                        }
                        .stroke(Color.white.opacity(0.3), style: StrokeStyle(lineWidth: 2, lineCap: .round, dash: [4, 6]))
                    }

                    // Stars
                    ForEach(c.stars.indices, id: \.self) { i in
                        StarView(
                            star: c.stars[i],
                            isConnected: gameState.isStarConnected(i),
                            isBlinking: gameState.isBlinking
                        )
                        .position(starPos(i, c: c, size: size, layout: layout))
                    }

                    // Star labels — Staggered Offset to prevent overlaps
                    ForEach(c.stars.indices, id: \.self) { i in
                        let pos = starPos(i, c: c, size: size, layout: layout)
                        
                        let pushDist: CGFloat = isPad ? 70 : 45
                        
                        let center = CGPoint(x: size.width/2, y: size.height/2)
                        let dx = pos.x - center.x
                        let dy = pos.y - center.y
                        
                        // Base angle from center
                        let baseAngle = atan2(dy, dx)
                        // Stagger angle slightly based on index to separate naturally close labels
                        let staggeredAngle = baseAngle + (Double(i).truncatingRemainder(dividingBy: 6) * 0.25) - 0.75
                        
                        let offX = cos(staggeredAngle) * pushDist
                        let offY = sin(staggeredAngle) * pushDist
                        
                        StarLabelView(
                            star: c.stars[i],
                            isAnchor: c.stars[i].isAnchor,
                            isConnected: gameState.isStarConnected(i),
                            offset: CGSize(width: offX, height: offY)
                        )
                        .position(pos)
                    }

                    // Guided teaching arrows
                    if gameState.isInGuidedMode {
                        let stepIdx = gameState.guidedStepIndex
                        if stepIdx < c.validConnections.count {
                            let conn = c.validConnections[stepIdx]
                            // Check if already done
                            let alreadyDone = gameState.drawnConnections.contains(where: {
                                ($0.fromIndex == conn.0 && $0.toIndex == conn.1) ||
                                ($0.fromIndex == conn.1 && $0.toIndex == conn.0)
                            })
                            if !alreadyDone {
                                GuidedStepArrowView(
                                    fromPos: starPos(conn.0, c: c, size: size, layout: layout),
                                    toPos: starPos(conn.1, c: c, size: size, layout: layout),
                                    fromName: c.stars[conn.0].name,
                                    toName: c.stars[conn.1].name,
                                    isAnchor: gameState.drawnConnections.isEmpty && c.stars[conn.0].isAnchor
                                )
                            }
                        }
                    }

                    // Snap target indicator
                    if let snap = snapTarget {
                        Circle()
                            .stroke(Color.zenithCyan.opacity(0.6), lineWidth: 2)
                            .frame(width: 30, height: 30)
                            .position(starPos(snap, c: c, size: size, layout: layout))
                            .transition(.scale)
                    }
                    
                    // Interaction Layer (Transparent) for Gestures
                    // We map the gesture location to star indices using getPos
                    Color.clear
                        .contentShape(Rectangle())
                        .gesture(
                            DragGesture(minimumDistance: 0)
                                .onChanged { value in
                                    let loc = value.location
                                    
                                    if fromStarIndex == nil {
                                        // Start dragging from a connected star
                                        if let start = closestConnectedStar(to: value.startLocation, in: c, size: size, layout: layout) {
                                            fromStarIndex = start
                                        }
                                    }
                                    
                                    if let from = fromStarIndex {
                                        dragCurrent = loc
                                        // Snap to any nearby star
                                        if let target = closestSnapTarget(to: value.location, fromIndex: from, in: c, size: size, layout: layout) {
                                            if snapTarget != target {
                                                snapTarget = target
                                                lightHaptic()
                                            }
                                        } else {
                                            snapTarget = nil
                                        }
                                    }
                                }
                                .onEnded { value in
                                    defer {
                                        dragCurrent = nil
                                        snapTarget = nil
                                        fromStarIndex = nil
                                    }
                                    guard let from = fromStarIndex, let to = snapTarget else { return }
                                    
                                    let success = gameState.attemptConnection(fromIndex: from, toIndex: to)
                                    if success {
                                        softHaptic() // Soft feedback for correct stars
                                        if gameState.isConstellationComplete() {
                                            handleCompletion()
                                        }
                                    } else {
                                        heavyHaptic() // Strong feedback for incorrect attempts
                                    }
                                }
                        )

                    // Guidance Controls (Premium Overlay)
                    // Only show if available AND (tutorial not done OR user asked for help)
                    let shouldShowGuidance = (gameState.guidedModeAvailable || gameState.showHint) 
                                             && !gameState.showCompletionBurst
                                             && (!gameState.hasCompletedTutorial || gameState.isInGuidedMode || gameState.showHint)

                    if shouldShowGuidance {
                        VStack {
                            Spacer()
                            HStack(spacing: 16) {
                                if gameState.showHint && !gameState.isInGuidedMode {
                                    Button {
                                        softHaptic()
                                        gameState.showHint = true // already true, but reinforces
                                    } label: {
                                        Text("Hint Active")
                                            .adaptiveFont(size: 13, weight: .bold)
                                            .foregroundColor(.white.opacity(0.9))
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 10)
                                            .background(Capsule().fill(Color.white.opacity(0.15)))
                                            .overlay(Capsule().stroke(Color.white.opacity(0.2), lineWidth: 1))
                                    }
                                    .disabled(true)
                                }

                                if gameState.guidedModeAvailable && !gameState.isInGuidedMode {
                                    Button {
                                        softHaptic()
                                        withAnimation { gameState.isInGuidedMode = true }
                                    } label: {
                                        HStack(spacing: 8) {
                                            Image(systemName: "sparkles")
                                                .font(.system(size: 14, weight: .bold))
                                            Text("GUIDE ME")
                                                .adaptiveFont(size: 14, weight: .black)
                                        }
                                        .foregroundColor(.black)
                                        .padding(.horizontal, 24)
                                        .padding(.vertical, 12)
                                        .background(
                                            Capsule()
                                                .fill(LinearGradient(colors: [.zenithGold, Color(red:1,green:0.8,blue:0.2)],
                                                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                                        )
                                        .shadow(color: .zenithGold.opacity(0.5), radius: 15, y: 5)
                                    }
                                }
                                
                                if gameState.isInGuidedMode {
                                    Button {
                                        softHaptic()
                                        withAnimation { gameState.isInGuidedMode = false }
                                    } label: {
                                        HStack(spacing: 8) {
                                            Image(systemName: "xmark")
                                                .font(.system(size: 12, weight: .bold))
                                            Text("STOP GUIDE")
                                                .adaptiveFont(size: 13, weight: .bold)
                                        }
                                        .foregroundColor(.white.opacity(0.7))
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 10)
                                        .background(Capsule().fill(Color.black.opacity(0.4)))
                                        .overlay(Capsule().stroke(Color.white.opacity(0.15), lineWidth: 1))
                                    }
                                    
                                    if let c = gameState.currentConstellation {
                                        Text("\(gameState.guidedStepIndex + 1) / \(c.validConnections.count)")
                                            .font(.system(size: 13, weight: .black, design: .monospaced))
                                            .foregroundColor(.zenithCyan)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 10)
                                            .background(Capsule().fill(Color.black.opacity(0.4)))
                                            .overlay(Capsule().stroke(Color.zenithCyan.opacity(0.3), lineWidth: 1))
                                    }
                                }
                            }
                        }
                        .padding(.bottom, isPad ? 140 : 110)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }

                    // Guidance Text Label (NEW)
                    if gameState.isInGuidedMode && !gameState.showCompletionBurst {
                        let stepIdx = gameState.guidedStepIndex
                        if stepIdx < c.validConnections.count {
                            let conn = c.validConnections[stepIdx]
                            VStack {
                                Spacer()
                                HStack(spacing: 12) {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("NEXT STEP")
                                            .font(.system(size: 8, weight: .black, design: .rounded))
                                            .tracking(1.5)
                                            .foregroundColor(Color.zenithCyan.opacity(0.7))
                                        
                                        let stepFontSize: CGFloat = isPad ? 18 : 14
                                        HStack(spacing: 6) {
                                            Text(c.stars[conn.0].name.uppercased())
                                                .adaptiveFont(size: 18, weight: .black)
                                            Image(systemName: "arrow.right")
                                                .font(.system(size: stepFontSize - 4, weight: .bold))
                                                .foregroundColor(Color.zenithCyan)
                                            Text(c.stars[conn.1].name.uppercased())
                                                .adaptiveFont(size: 18, weight: .black)
                                        }
                                        .foregroundColor(.white)
                                    }
                                }
                                .padding(.horizontal, 24)
                                .padding(.vertical, 14)
                                .background(
                                    ZStack {
                                        VisualEffectView()
                                        Color.black.opacity(0.2)
                                    }
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.zenithCyan.opacity(0.2), lineWidth: 1.5))
                                .padding(.bottom, 32)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                            }
                            .frame(maxWidth: .infinity)
                        }
                    }
                    
                    // Tutorial Overlay (NEW)
                    // Only show if tutorial is active, no lines drawn yet, and no burst
                    if gameState.isTutorialActive 
                        && gameState.drawnConnections.isEmpty 
                        && !gameState.showCompletionBurst {
                        
                        VStack(spacing: 20) {
                            Spacer()
                            VStack(spacing: 12) {
                                Image(systemName: "hand.draw")
                                    .font(.system(size: 32, weight: .light))
                                    .foregroundColor(.white)
                                    .symbolEffect(.bounce, options: .repeating)
                                
                                Text("THE HUNTER AWAITS")
                                    .font(.system(size: 20, weight: .black, design: .rounded))
                                    .tracking(2)
                                
                                Text("Connect the stars from the golden anchor.")
                                    .font(.system(size: 16, weight: .medium, design: .rounded))
                                    .multilineTextAlignment(.center)
                                    .opacity(0.9)
                            }
                            .padding(24)
                            .foregroundColor(.white)
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 32))
                            .overlay(RoundedRectangle(cornerRadius: 32).stroke(.white.opacity(0.1), lineWidth: 1))
                            .shadow(color: .black.opacity(0.4), radius: 20)
                            .padding(.horizontal, 32)
                            .padding(.bottom, 40)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                        .zIndex(10)
                        .allowsHitTesting(false) // Allow touches to pass through to stars underneath
                    }
                } // End ZStack
            } // End if let c
        } // End GeometryReader
        .onChange(of: gameState.drawnConnections) {
            // Auto-advance guided step
            gameState.guidedStepIndex = gameState.drawnConnections.count
            if let c = gameState.currentConstellation, gameState.guidedStepIndex >= c.validConnections.count {
                gameState.isInGuidedMode = false
            }
        }
    }

    private func calculateLayout(for c: Constellation, size: CGSize) -> (scale: Double, midX: Double, midY: Double) {
        let minX = c.stars.map { $0.normalizedPosition.x }.min() ?? 0
        let maxX = c.stars.map { $0.normalizedPosition.x }.max() ?? 1
        let minY = c.stars.map { $0.normalizedPosition.y }.min() ?? 0
        let maxY = c.stars.map { $0.normalizedPosition.y }.max() ?? 1
        
        let w = max(maxX - minX, 0.1)
        let h = max(maxY - minY, 0.1)
        
        let isPad = UIDevice.current.userInterfaceIdiom == .pad
        // Even more conservative in landscape (where height is limited)
        let isLandscape = w > h
        let maxUsage: Double = isPad ? (isLandscape ? 0.65 : 0.72) : 0.68
        
        let scale = min(maxUsage / w, maxUsage / h)
        let midX = (minX + maxX) / 2
        let midY = (minY + maxY) / 2
        
        return (scale, midX, midY)
    }

    private func starPos(_ index: Int, c: Constellation, size: CGSize, layout: (Double, Double, Double)) -> CGPoint {
        let (scale, midX, midY) = layout
        let s = c.stars[index]
        let nx = (s.normalizedPosition.x - midX) * scale + 0.5
        let ny = (s.normalizedPosition.y - midY) * scale + 0.5
        return CGPoint(x: nx * size.width, y: ny * size.height)
    }

    private func distance(from a: CGPoint, to b: CGPoint) -> Double {
        sqrt(pow(a.x - b.x, 2) + pow(a.y - b.y, 2))
    }

    private func closestConnectedStar(to point: CGPoint, in c: Constellation, size: CGSize, layout: (Double, Double, Double)) -> Int? {
        var best: Int? = nil
        var bestDist = Double.infinity
        for i in c.stars.indices {
            if gameState.isStarConnected(i) || c.stars[i].isAnchor {
                let d = distance(from: point, to: starPos(i, c: c, size: size, layout: layout))
                if d < bestDist && d < 50 {
                    bestDist = d
                    best = i
                }
            }
        }
        return best
    }

    private func closestSnapTarget(to point: CGPoint, fromIndex: Int, in c: Constellation, size: CGSize, layout: (Double, Double, Double)) -> Int? {
        var best: Int? = nil
        var bestDist = Double.infinity
        for i in c.stars.indices {
            // Cannot connect to yourself
            guard i != fromIndex else { continue }
            
            let d = distance(from: point, to: starPos(i, c: c, size: size, layout: layout))
            if d < bestDist && d < 65 { // Generous snap for mobile feel
                bestDist = d
                best = i
            }
        }
        return best
    }

    private func handleCompletion() {
        // Interstellar Cinematic Completion: More time to appreciate work
        gameState.isBlinking = true
        
        // Stage 1: Success Haptic and Burst
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            successHaptic()
            withAnimation(.interstellarStandard) {
                gameState.showCompletionBurst = true
            }
        }
        
        // Stage 2: Slower, more elegant transition to Reveal screen
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.2) {
            withAnimation(.interstellarCinematic) {
                gameState.phase = .zoomReveal
            }
        }
    }
}

