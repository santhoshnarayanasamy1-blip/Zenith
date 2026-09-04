import SwiftUI

struct MythologyView: View {
    let gameState: GameState
    @State private var cardOffset: Double = 600
    @State private var titleOpacity: Double = 0
    @State private var cardsOpacity: Double = 0
    @State private var cardsOffset: Double = 40
    @State private var greekPlaying = false
    @State private var romanPlaying = false

    var body: some View {
        ZStack {
            NightSkyView(showAurora: true)
            Color.black.opacity(0.65).ignoresSafeArea()

            VStack(spacing: 0) {
                // Header
                HStack(spacing: 12) {
                    // Map Button
                    Button {
                        gameState.synthesizer?.stopSpeaking(at: .immediate)
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            gameState.phase = .menu
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text("Map")
                        }
                        .adaptiveFont(size: 14, weight: .bold)
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                        .overlay(Capsule().stroke(.white.opacity(0.1), lineWidth: 1))
                    }

                    // Back to Constellation
                    Button {
                        gameState.synthesizer?.stopSpeaking(at: .immediate)
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            gameState.phase = .zoomReveal
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "eye")
                            Text("Reveal")
                        }
                        .adaptiveFont(size: 14, weight: .bold)
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                    }
                    Spacer()
                }
                .padding(.top, 16)
                .padding(.leading, 20)

                Spacer()

                if let c = gameState.currentConstellation {
                    VStack(spacing: 0) {
                        // Drag indicator for "Sheet" look
                        Capsule()
                            .fill(.white.opacity(0.2))
                            .frame(width: 36, height: 4)
                            .padding(.top, 12)
                            .padding(.bottom, 24)

                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 32) {
                                // Title Section
                                VStack(spacing: 12) {
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 40)) // Defaulting to larger size, adaptiveFont not for Image
                                        .foregroundStyle(Color.Gradients.subtitle)
                                        .shadow(color: Color.zenithCyan.opacity(0.3), radius: 10)
                                    
                                    Text(c.name.capitalized)
                                        .adaptiveFont(size: 68, weight: .black)
                                        .foregroundStyle(Color.Gradients.title)
                                        .shadow(color: .white.opacity(0.1), radius: 8)
                                    
                                    Text(c.latinName.uppercased())
                                        .adaptiveFont(size: 14, weight: .black)
                                        .tracking(4)
                                        .foregroundStyle(Color.Gradients.subtitle)
                                }
                                .opacity(titleOpacity)
                                .scaleEffect(titleOpacity)
                                .padding(.top, isPad ? 40 : 20) // isPad still used here, but not declared in body

                                // Staggered Mythology Cards
                                GeometryReader { geo in
                                    let isLandscape = geo.size.width > 500
                                    
                                    VStack(spacing: 32) {
                                        Group {
                                            if isLandscape {
                                                HStack(alignment: .top, spacing: 20) {
                                                    mythologySection(
                                                        icon: "🏛", title: "GREEK ORIGIN",
                                                        text: c.greekMythology, color: Color.zenithCyan,
                                                        isPlaying: greekPlaying
                                                    ) { toggleGreek(c) }
                                                    
                                                    mythologySection(
                                                        icon: "⚔️", title: "ROMAN LEGEND",
                                                        text: c.romanMythology, color: Color.zenithPurple,
                                                        isPlaying: romanPlaying
                                                    ) { toggleRoman(c) }
                                                }
                                            } else {
                                                VStack(spacing: 24) {
                                                    mythologySection(
                                                        icon: "🏛", title: "GREEK ORIGIN",
                                                        text: c.greekMythology, color: Color.zenithCyan,
                                                        isPlaying: greekPlaying
                                                    ) { toggleGreek(c) }
                                                    
                                                    mythologySection(
                                                        icon: "⚔️", title: "ROMAN LEGEND",
                                                        text: c.romanMythology, color: Color.zenithPurple,
                                                        isPlaying: romanPlaying
                                                    ) { toggleRoman(c) }
                                                    
                                                    // Connected Stories
                                                    if !c.relatedConstellations.isEmpty {
                                                        VStack(alignment: .leading, spacing: 14) {
                                                            HStack {
                                                                Text("✨").font(.system(size: 20))
                                                                Text("CONNECTED STORIES")
                                                                    .font(.system(size: 13, weight: .black, design: .rounded))
                                                                    .tracking(2)
                                                                    .foregroundStyle(Color.Gradients.subtitle)
                                                                Spacer()
                                                            }
                                                            .padding(.horizontal, 20)
                                                            .padding(.top, 20)
                                                            
                                                            ForEach(c.relatedConstellations, id: \.name) { related in
                                                                VStack(alignment: .leading, spacing: 6) {
                                                                    Text(related.name.uppercased())
                                                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                                                        .foregroundColor(.white)
                                                                    Text(related.relationship)
                                                                        .font(.system(size: 14, weight: .regular, design: .rounded))
                                                                        .foregroundColor(.white.opacity(0.8))
                                                                        .lineSpacing(4)
                                                                        .fixedSize(horizontal: false, vertical: true)
                                                                }
                                                                .padding(.horizontal, 20)
                                                                .padding(.bottom, 16)
                                                            }
                                                        }
                                                        .background(
                                                            RoundedRectangle(cornerRadius: 24)
                                                                .fill(.white.opacity(0.04))
                                                                .overlay(
                                                                    RoundedRectangle(cornerRadius: 24)
                                                                        .stroke(Color.zenithGold.opacity(0.3), lineWidth: 1)
                                                                )
                                                        )
                                                    }
                                                }
                                            }
                                        }

                                        // Connected Stories Section
                                        if !c.relatedConstellations.isEmpty {
                                            connectedStoriesSection(constellation: c)
                                        }

                                        // Action Button
                                        Button {
                                            lightHaptic()
                                            gameState.synthesizer?.stopSpeaking(at: .immediate)
                                            gameState.completeCurrentConstellation()
                                            // Smooth transition to next phase
                                            withAnimation(.interstellarStandard) {
                                                gameState.phase = gameState.allComplete ? .completed : .rewardScenery
                                            }
                                        } label: {
                                            HStack(spacing: 12) {
                                                Text("COMPLETE CONSTELLATION")
                                                    .adaptiveFont(size: 16, weight: .black)
                                                    .tracking(2)
                                                Image(systemName: "checkmark.circle.fill")
                                                    .font(.system(size: 20))
                                            }
                                            .foregroundColor(.black)
                                            .padding(.vertical, 20)
                                            .frame(maxWidth: .infinity)
                                            .background(
                                                Capsule()
                                                    .fill(LinearGradient(colors: [.white, Color(hue: 0.6, saturation: 0.1, brightness: 1.0)],
                                                                         startPoint: .top, endPoint: .bottom))
                                                    .shadow(color: .zenithCyan.opacity(0.5), radius: 20, y: 5)
                                            )
                                            .overlay(
                                                Capsule()
                                                    .stroke(Color.white.opacity(0.8), lineWidth: 1)
                                            )
                                        }
                                        .padding(.horizontal, 20)
                                        .padding(.top, 24)
                                        .padding(.bottom, geo.safeAreaInsets.bottom > 0 ? 20 : 60)
                                    }
                                }
                                .frame(height: geoWidthHeight(c).h + 200)
                                .opacity(cardsOpacity)
                                .offset(y: cardsOffset)
                            }
                            .padding(.horizontal, isPad ? 40 : 24) // isPad still used here
                        }
                    }
                    .background(
                        ZStack {
                            VisualEffectView()
                            Color.black.opacity(0.2)
                        }
                    )
                    .clipShape(TopRoundedRectangle(radius: 44))
                    .overlay(
                        TopRoundedRectangle(radius: 44)
                            .stroke(Color.white.opacity(0.12), lineWidth: 1)
                    )
                    .frame(maxHeight: .infinity) // Allow scrolling to handle it
                    .offset(y: cardOffset)
                    .transition(.move(edge: .bottom))
                }
            }
        }
        .statusBarHidden(true)
        .onAppear { animateIn() }
    }

    private func animateIn() {
        withAnimation(.spring(response: 0.8, dampingFraction: 0.82)) {
            cardOffset = 0
        }
        withAnimation(.easeOut(duration: 0.7).delay(0.4)) {
            titleOpacity = 1
        }
        withAnimation(.spring(response: 0.7, dampingFraction: 0.75).delay(0.6)) {
            cardsOpacity = 1
            cardsOffset = 0
        }
        
        // Auto-voice removed per user request - manual trigger only
    }

    private func toggleGreek(_ c: Constellation) {
        if greekPlaying {
            gameState.synthesizer?.stopSpeaking(at: .immediate)
            greekPlaying = false
        } else {
            romanPlaying = false
            greekPlaying = true
            gameState.speakText(c.greekMythology)
        }
    }

    private func toggleRoman(_ c: Constellation) {
        if romanPlaying {
            gameState.synthesizer?.stopSpeaking(at: .immediate)
            romanPlaying = false
        } else {
            greekPlaying = false
            romanPlaying = true
            gameState.speakText(c.romanMythology)
        }
    }

    private func geoWidthHeight(_ c: Constellation) -> (h: CGFloat, w: CGFloat) {
        // Estimates height needed for content scroll area consistency
        let greekLines = CGFloat(c.greekMythology.count / 35)
        let romanLines = CGFloat(c.romanMythology.count / 35)
        let maxLines = max(greekLines, romanLines)
        return (maxLines * 26 + 100, 400)
    }

    @ViewBuilder
    private func mythologySection(icon: String, title: String, text: String, color: Color,
                                  isPlaying: Bool, onTap: @escaping () -> Void) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text(icon).font(.system(size: 20))
                Text(title)
                    .font(.system(size: 13, weight: .black, design: .rounded))
                    .tracking(2)
                    .foregroundStyle(Color.Gradients.subtitle)
                Spacer()
                Button(action: {
                    lightHaptic()
                    onTap()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: isPlaying ? "speaker.wave.3.fill" : "speaker.wave.2.fill")
                        Text(isPlaying ? "STOP VOICE" : "READ STORY")
                            .font(.system(size: 10, weight: .bold))
                    }
                    .font(.system(size: 14))
                    .foregroundColor(color)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(color.opacity(0.15))
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(color.opacity(0.3), lineWidth: 1))
                }
            }
            
            Text(text)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .lineSpacing(8)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(color.opacity(0.2), lineWidth: 1)
                )
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title), \(icon)")
        .accessibilityHint("Read the \(title) about this constellation")
    }
    
    @ViewBuilder
    private func connectedStoriesSection(constellation c: Constellation) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "link.circle.fill")
                    .font(.system(size: 18))
                    .foregroundColor(.zenithGold)
                Text("CONNECTED STORIES")
                    .font(.system(size: 13, weight: .black, design: .rounded))
                    .tracking(1.5)
                    .foregroundColor(.zenithGold)
            }
            
            ForEach(Array(c.relatedConstellations.enumerated()), id: \.offset) { _, related in
                HStack(spacing: 12) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 14))
                        .foregroundColor(.zenithGold)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(related.name.uppercased())
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .tracking(1)
                            .foregroundColor(.white)
                        Text(related.relationship)
                            .font(.system(size: 13, weight: .regular, design: .rounded))
                            .foregroundColor(.white.opacity(0.7))
                            .lineSpacing(4)
                    }
                }
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.zenithGold.opacity(0.2), lineWidth: 1)
                )
        )
        .padding(.bottom, 40)
    }
}

