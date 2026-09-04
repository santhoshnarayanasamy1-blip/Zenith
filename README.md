# Zenith 🌟

**Zenith** is an interactive constellation learning app built with SwiftUI for Apple Platforms (iOS, iPadOS, macOS via Catalyst).

## About

Zenith guides users through the night sky by connecting stars to form constellations across four seasons — Winter, Spring, Summer, and Autumn. Each constellation reveals its mythology, fun facts, and a cinematic reward scene.

## Features

- 🌌 **19 real constellations** across 4 seasons
- 🎮 **Interactive star connection gameplay** with undo/redo
- 🧭 **Guided tutorial mode** for beginners
- 🏛️ **Greek & Roman mythology** for each constellation
- 🎵 **Procedurally synthesized ambient music** (no external audio files needed)
- 📳 **Haptic feedback** throughout the experience
- 🌠 **Cinematic reward sceneries** (Aurora, Arctic Fjord, Tundra, etc.)
- ♿ **Accessibility labels** on all interactive elements
- 📱 **Supports iPhone, iPad, and Mac** (Catalyst)

## Requirements

- **Xcode** 15.0+
- **iOS** 17.0+ / **macOS** 14.0+
- **Swift Playgrounds** 4.5+ (can open `.swiftpm` directly)

## How to Open

1. Open `Zenith.swiftpm` in **Xcode 15+** or **Swift Playgrounds 4.5+** on macOS
2. Select your target device (iPhone / iPad simulator or Mac)
3. Build & Run (⌘R)

## Project Structure

```
Zenith.swiftpm/
├── Package.swift
└── Sources/
    ├── ZenithApp.swift           # App entry point
    ├── ContentView.swift         # Root view / phase router
    ├── CoreModels.swift          # Data models (Star, Constellation, Season...)
    ├── GameState.swift           # Central observable game state
    ├── ConstellationDatabase.swift # All 19 constellation definitions
    ├── ConstellationBoardView.swift # Main star-connecting board
    ├── ConstellationFigure.swift # Constellation shape rendering
    ├── GameView.swift            # In-game layout & controls
    ├── MenuView.swift            # Season selection menu
    ├── SplashView.swift          # Launch / splash screen
    ├── MythologyView.swift       # Mythology reveal screen
    ├── ZoomRevealView.swift      # Zoom-in cinematic transition
    ├── CelebrationView.swift     # Constellation completion celebration
    ├── EnvironmentViews.swift    # Background scenes (aurora, tundra...)
    ├── StarView.swift            # Individual star rendering
    ├── ConnectionLineView.swift  # Line drawing between stars
    ├── CompletionBurstView.swift # Particle burst on completion
    ├── SoundManager.swift        # Procedural ambient music engine
    ├── Haptics.swift             # Haptic feedback helpers
    ├── Extensions.swift          # Color palette, animations, view helpers
    └── Resources/                # App icon & background assets
```

## Submitted For

Apple Swift Student Challenge 2025
