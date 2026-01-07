import SwiftUI

struct ContentView: View {
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted: Bool = false
    @State private var isAuthenticated: Bool = false

    var body: some View {
        Group {
            if !isOnboardingCompleted {
                OnboardingView(isOnboardingCompleted: $isOnboardingCompleted)
            } else if !isAuthenticated {
                LoginView(isAuthenticated: $isAuthenticated)
            } else {
                MainTabView(isAuthenticated: $isAuthenticated)
            }
        }
    }
}

#Preview {
    ContentView()
}
