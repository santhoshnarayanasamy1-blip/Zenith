import SwiftUI

// MARK: - Menu View

struct MainMenuView: View {
    let gameState: GameState
    @Environment(\.horizontalSizeClass) var sizeClass
    @State private var selectedSeason: Season? = nil
    @State private var appeared = false
    @State private var showReplayTutorial = false

    var body: some View {
        GeometryReader { geo in
            ZStack {
                NightSkyView(showAurora: false)

                ScrollView(showsIndicators: false) {
                    LazyVStack(spacing: isPad ? 48 : 36) {
                        // Top spacing
                        Color.clear.frame(height: isPad ? 40 : 20)

                        headerSection()

                        // Tutorial Replay (Prominent at top)
                        replayButton()
                        
                        // Season Sections
                        ForEach(Season.allCases, id: \.self) { season in
                            seasonSection(season: season, geo: geo)
                        }

                        Color.clear.frame(height: 80)
                    }
                    .padding(.horizontal, isPad ? 40 : 24)
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) { appeared = true }
        }
    }

    // MARK: - Header

    @ViewBuilder
    private func headerSection() -> some View {
        VStack(spacing: isPad ? 16 : 12) {
            Text("ZENITH")
                .adaptiveFont(size: 64, weight: .black)
                .tracking(isPad ? 12 : 8)
                .foregroundStyle(Color.Gradients.title)
                .shadow(color: .white.opacity(0.15), radius: 10)

            Text("CELESTIAL ATLAS")
                .adaptiveFont(size: 16, weight: .black)
                .tracking(isPad ? 8 : 6)
                .foregroundStyle(Color.Gradients.subtitle)

            progressBar
        }
        .opacity(appeared ? 1 : 0)
        .offset(y: appeared ? 0 : -20)
    }

    private var progressBar: some View {
        let total = ConstellationDatabase.all.count
        let completed = gameState.completedConstellations.count
        let pct = total > 0 ? Double(completed) / Double(total) : 0

        return VStack(spacing: 6) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(.white.opacity(0.08)).frame(height: 4)
                    Capsule().fill(LinearGradient(colors: [.zenithCyan, .zenithPurple],
                                                  startPoint: .leading, endPoint: .trailing))
                        .frame(width: geo.size.width * pct, height: 4)
                }
            }
            .frame(height: 4)
            .padding(.horizontal, 60)

            Text("\(completed)/\(total) DISCOVERED")
                .adaptiveFont(size: 11, weight: .bold)
                .tracking(2)
                .foregroundColor(.white.opacity(0.35))
        }
    }

    // MARK: - Season Section

    @ViewBuilder
    private func seasonSection(season: Season, geo: GeometryProxy) -> some View {
        let constellations = ConstellationDatabase.all.filter { $0.season == season }

        VStack(alignment: .leading, spacing: isPad ? 20 : 16) {
            // Season header
            HStack(spacing: 10) {
                Text(season.emoji)
                    .font(.system(size: 20))
                Text(season.rawValue.uppercased())
                    .adaptiveFont(size: 14, weight: .black)
                    .tracking(3)
                    .foregroundColor(.white.opacity(0.6))
                
                Rectangle()
                    .fill(.white.opacity(0.1))
                    .frame(height: 1)
            }
            .padding(.leading, 4)

            // Dynamic grid calculation
            let cardWidth: CGFloat = isPad ? 180 : 140
            let columns = [GridItem(.adaptive(minimum: cardWidth, maximum: cardWidth * 1.5), spacing: isPad ? 16 : 12)]

            LazyVGrid(columns: columns, spacing: isPad ? 16 : 12) {
                ForEach(constellations, id: \.name) { c in
                    let isCompleted = gameState.completedConstellations.contains(c.name)
                    let isUnlocked = gameState.isSeasonUnlocked(c.season)
                    
                    ConstellationCardView(
                        constellation: c,
                        isCompleted: isCompleted,
                        isLocked: !isUnlocked
                    )
                    .onTapGesture {
                        guard isUnlocked else {
                            mediumHaptic()
                            return
                        }
                        lightHaptic()
                        gameState.startConstellation(c)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("\(c.name)")
                    .accessibilityHint(isUnlocked ? "Start \(c.name) constellation" : "Locked. Complete easier constellations first.")
                    .accessibilityAddTraits(isUnlocked ? .isButton : [])
                }
            }
        }
    }

    // MARK: - Replay Button

    @ViewBuilder
    private func replayButton() -> some View {
        if gameState.hasCompletedTutorial {
            Button {
                lightHaptic()
                gameState.startTutorial()
            } label: {
                HStack(spacing: 12) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 18))
                        .foregroundColor(.zenithGold)
                    Text("PLAY TUTORIAL")
                        .adaptiveFont(size: 14, weight: .black)
                        .tracking(2)
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white.opacity(0.5))
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 18)
                .background(
                    LinearGradient(colors: [Color.zenithCyan.opacity(0.2), Color.zenithPurple.opacity(0.2)], startPoint: .leading, endPoint: .trailing)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(LinearGradient(colors: [.zenithCyan, .zenithPurple], startPoint: .leading, endPoint: .trailing), lineWidth: 1.5)
                )
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(color: Color.zenithCyan.opacity(0.3), radius: 8, y: 4)
            }
            .padding(.top, 10)
        }
    }
}

// MARK: - Constellation Card

struct ConstellationCardView: View {
    let constellation: Constellation
    let isCompleted: Bool
    let isLocked: Bool
    @State private var scale: CGFloat = 1.0

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                // Background (Deep space gradient)
                LinearGradient(colors: [.spaceDeep, .spaceDeepest], startPoint: .topLeading, endPoint: .bottomTrailing)
                
                // Subtle radial nebula glow
                RadialGradient(colors: [
                    Color.zenithCyan.opacity(isLocked ? 0 : (isCompleted ? 0.12 : 0.05)),
                    .clear
                ], center: .center, startRadius: 0, endRadius: w * 0.8)
                
                VStack(spacing: 0) {
                    
                    // Constellation Geometry (Top half)
                    ZStack {
                        // Drawing the connections and stars beautifully
                        Canvas { ctx, size in
                            let s = min(size.width, size.height)
                            let xs = constellation.stars.map { $0.normalizedPosition.x }
                            let ys = constellation.stars.map { $0.normalizedPosition.y }
                            guard let minX = xs.min(), let maxX = xs.max(),
                                  let minY = ys.min(), let maxY = ys.max() else { return }
                            
                            let rangeX = max(maxX - minX, 0.01)
                            let rangeY = max(maxY - minY, 0.01)
                            
                            // Scale to safely fit inside Canvas padding
                            let margin = s * 0.15
                            let drawSize = s - margin * 2
                            let fitScale = drawSize / max(rangeX, rangeY)
                            let offsetX = (size.width - (rangeX * fitScale)) / 2.0
                            let offsetY = (size.height - (rangeY * fitScale)) / 2.0
                            
                            func pt(_ star: Star) -> CGPoint {
                                return CGPoint(x: offsetX + (star.normalizedPosition.x - minX) * fitScale,
                                               y: offsetY + (star.normalizedPosition.y - minY) * fitScale)
                            }
                            
                            // Lines
                            for conn in constellation.validConnections {
                                guard conn.0 < constellation.stars.count,
                                      conn.1 < constellation.stars.count else { continue }
                                let p1 = pt(constellation.stars[conn.0])
                                let p2 = pt(constellation.stars[conn.1])
                                var path = Path()
                                path.move(to: p1)
                                path.addLine(to: p2)
                                
                                ctx.opacity = isLocked ? 0.15 : 0.4
                                ctx.stroke(path, with: .color(Color.zenithCyan.opacity(0.5)), style: StrokeStyle(lineWidth: isCompleted ? 2.5 : 1.5, lineCap: .round))
                                
                                if isCompleted {
                                    ctx.opacity = 0.2
                                    ctx.stroke(path, with: .color(.zenithCyan), style: StrokeStyle(lineWidth: 4, lineCap: .round))
                                }
                            }
                            
                            // Stars
                            for star in constellation.stars {
                                let p = pt(star)
                                let r = star.isAnchor ? 3.0 : 2.0
                                
                                if !isLocked {
                                    ctx.opacity = 0.4
                                    ctx.fill(Path(ellipseIn: CGRect(x: p.x - r*2.5, y: p.y - r*2.5, width: r*5, height: r*5)),
                                             with: .color(.zenithCyan))
                                }
                                ctx.opacity = isLocked ? 0.3 : 1.0
                                ctx.fill(Path(ellipseIn: CGRect(x: p.x - r, y: p.y - r, width: r*2, height: r*2)),
                                         with: .color(.white))
                            }
                        }
                        .frame(height: h * 0.55)
                    }
                    
                    Spacer()
                    
                    // Typography (Bottom half)
                    VStack(spacing: 6) {
                        Text(constellation.name.capitalized)
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                            .foregroundStyle(isLocked ? AnyShapeStyle(Color.white.opacity(0.2)) : AnyShapeStyle(Color.Gradients.title))
                            .shadow(color: isLocked ? .clear : Color.white.opacity(0.1), radius: 5)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                        
                        Text(constellation.latinName.uppercased())
                            .font(.system(size: 11, weight: .black, design: .rounded))
                            .tracking(2)
                            .foregroundStyle(isLocked ? AnyShapeStyle(Color.white.opacity(0.15)) : AnyShapeStyle(Color.Gradients.subtitle))
                            .lineLimit(1)
                    }
                    .padding(.horizontal, 8)
                    
                    Spacer()
                    
                    // Difficulty Label
                    HStack(spacing: 4) {
                        Circle().fill(constellation.difficulty == .easy ? Color.zenithCyan : Color.zenithGold)
                            .frame(width: 5, height: 5)
                        Text(constellation.difficulty.rawValue.uppercased())
                            .font(.system(size: 9, weight: .black, design: .rounded))
                            .tracking(1)
                            .foregroundStyle(constellation.difficulty == .easy ? Color.Gradients.subtitle : Color.Gradients.body)
                    }
                    .padding(.bottom, 16)
                    .opacity(isLocked ? 0.3 : 1.0)
                }
            }
            // Lock overlay
            .overlay(
                Group {
                    if isCompleted {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: 20))
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.white, Color.zenithGold)
                            .shadow(color: Color.zenithGold.opacity(0.5), radius: 4)
                            .padding(12)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                    }
                    if isLocked {
                        Color.black.opacity(0.4)
                        Image(systemName: "lock.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.white.opacity(0.4))
                    }
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isCompleted ? Color.zenithGold.opacity(0.4) : (isLocked ? .white.opacity(0.05) : .white.opacity(0.15)),
                        lineWidth: 1.5
                    )
            )
            .shadow(color: isCompleted ? Color.zenithGold.opacity(0.2) : .black.opacity(0.3), radius: 10, y: 5)
            .scaleEffect(scale)
        }
        .frame(height: 220) // Fixed elegant aspect ratio
    }
}
