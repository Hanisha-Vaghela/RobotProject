import SwiftUI
import FirebaseCore

@main
struct Constant: App {
    init() { FirebaseApp.configure() }

    var body: some Scene {
        WindowGroup { HomeScreenView() }
    }
}