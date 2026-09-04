import SwiftUI

@main
struct ZenithApp: App {
    init() {
        SoundManager.shared.startMusic()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
