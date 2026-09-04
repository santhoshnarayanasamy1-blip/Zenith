import SwiftUI

// MARK: - App Main Entry View

struct ContentView: View {
    @State private var gameState = GameState()

    var body: some View {
        ZStack {
            switch gameState.phase {
            case .splash:
                SplashView(gameState: gameState)
                    .transition(.opacity.animation(.interstellarStandard))
            
            case .menu:
                MainMenuView(gameState: gameState)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .scale(scale: 0.95)).animation(.interstellarStandard),
                        removal: .opacity.animation(.interstellarElegant)
                    ))
            
            case .playing:
                GameView(gameState: gameState)
                    .transition(.opacity.animation(.interstellarStandard))
            
            case .zoomReveal:
                ZoomRevealView(gameState: gameState)
                    .transition(.opacity.animation(.interstellarCinematic))
            
            case .mythology:
                MythologyView(gameState: gameState)
                    .transition(.opacity.animation(.interstellarStandard))
            
            case .rewardScenery:
                RewardSceneryView(gameState: gameState)
                    .transition(.opacity.animation(.interstellarCinematic))
            
            case .completed:
                FinalCompletionView(gameState: gameState)
                    .transition(.opacity.animation(.interstellarCinematic))
            
            case .blackScreen:
                Color.black.ignoresSafeArea()
                    .onAppear {
                        // Small delay before splash for smoother launch
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            withAnimation(.interstellarStandard) {
                                gameState.phase = .splash
                            }
                        }
                    }
            }
        }
        .animation(.easeInOut(duration: 0.5), value: gameState.phase)
        #if os(iOS)
        .statusBarHidden(true)
        #endif
    }
}
