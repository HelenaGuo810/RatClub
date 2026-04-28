import SwiftUI

@main
struct SpotMeApp: App {
    @StateObject private var router = AppRouter()

    var body: some Scene {
        WindowGroup {
            Group {
                if router.isAuthenticated {
                    if router.hasCompletedOnboarding {
                        MainTabView()
                    } else {
                        OnboardingView()
                    }
                } else {
                    LandingView()
                }
            }
            .environmentObject(router)
            .preferredColorScheme(.dark)
        }
    }
}

// MARK: - App Router
final class AppRouter: ObservableObject {
    @Published var isAuthenticated = false
    @Published var hasCompletedOnboarding = false
    @Published var selectedTab: Tab = .community

    enum Tab: Int {
        case community, matching, gymnet, profile
    }

    func logIn() {
        withAnimation { isAuthenticated = true }
    }

    func signOut() {
        withAnimation {
            isAuthenticated = false
            hasCompletedOnboarding = false
        }
    }

    func completeOnboarding() {
        withAnimation { hasCompletedOnboarding = true }
    }
}
