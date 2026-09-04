import SwiftUI

struct GameView: View {
    let gameState: GameState

    var body: some View {
        ZStack {
            NightSkyView(showAurora: true)
            Color.black.opacity(0.05).ignoresSafeArea()

            VStack(spacing: 0) {
                // Header bar
                HStack(spacing: 0) {
                    Button {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            gameState.phase = .menu
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text("Map")
                        }
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                        .overlay(Capsule().stroke(.white.opacity(0.1), lineWidth: 1))
                    }

                    Spacer()

                    if let c = gameState.currentConstellation {
                        // Top Bar Center
                        VStack(spacing: 2) {
                            Text(c.name.uppercased())
                                .font(.system(size: 16, weight: .black, design: .rounded))
                                .tracking(2)
                                .foregroundColor(.white)
                            
                            Text(c.latinName)
                                .font(.system(size: 10, weight: .bold, design: .serif))
                                .italic()
                                .foregroundColor(Color.zenithGold.opacity(0.8))
                        }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 8)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                        .overlay(Capsule().stroke(.white.opacity(0.1), lineWidth: 1))
                        .shadow(color: .black.opacity(0.2), radius: 10)
                    }

                    Spacer()

                    HStack(spacing: 8) {
                        actionButton(icon: "arrow.uturn.backward", disabled: gameState.drawnConnections.isEmpty) {
                            gameState.undoLastConnection()
                        }
                        actionButton(icon: "arrow.uturn.forward", disabled: gameState.redoStack.isEmpty) {
                            gameState.redoConnection()
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // Board
                ConstellationBoardView(gameState: gameState)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .zIndex(1)

                // Footer / Encouragement
                if !gameState.isTutorialActive && !gameState.isInGuidedMode && !gameState.showHint {
                    Text(gameState.currentEncouragement.uppercased())
                        .font(.system(size: UIDevice.current.userInterfaceIdiom == .pad ? 14 : 11, weight: .black, design: .rounded)) // Slightly smaller for realism
                        .tracking(2)
                        .foregroundColor(.white.opacity(0.4))
                        .padding(.horizontal, 24)
                        .padding(.bottom, 32)
                        .frame(maxWidth: .infinity)
                        .id(gameState.encouragementIndex)
                        .transition(.opacity)
                        .animation(.easeInOut(duration: 0.5), value: gameState.encouragementIndex)
                        .zIndex(3)
                }
            }

            // Completion burst overlay
            if gameState.showCompletionBurst {
                CompletionBurstView()
                    .ignoresSafeArea()
            }
        }
        .statusBarHidden(true)
    }

    private func actionButton(icon: String, disabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(disabled ? .white.opacity(0.2) : .white)
                .frame(width: 40, height: 40)
                .background(.ultraThinMaterial.opacity(disabled ? 0.3 : 1.0))
                .clipShape(Circle())
                .overlay(Circle().stroke(.white.opacity(0.1), lineWidth: 1))
        }
        .disabled(disabled)
    }
}
