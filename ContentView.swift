import SwiftUI

// MARK: - Main Tab Container
struct MainTabView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $router.selectedTab) {
                CommunityFeedView()
                    .tag(AppRouter.Tab.community)

                MatchingMapView()
                    .tag(AppRouter.Tab.matching)

                GymNetView()
                    .tag(AppRouter.Tab.gymnet)

                ProfilePlaceholderView()
                    .tag(AppRouter.Tab.profile)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            SMBottomNavBar(selected: $router.selectedTab)
        }
        .ignoresSafeArea(edges: .bottom)
        .background(Color.smBgPrimary)
    }
}

// MARK: - Bottom Navigation Bar
struct SMBottomNavBar: View {
    @Binding var selected: AppRouter.Tab

    private let items: [(label: String, symbol: String, tab: AppRouter.Tab)] = [
        ("COMMUNITY", "person.3.fill", .community),
        ("MATCHING",  "bolt.fill",     .matching),
        ("GYMNET",    "dumbbell.fill",  .gymnet),
        ("PROFILE",   "person.fill",   .profile),
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(items, id: \.tab) { item in
                Button {
                    selected = item.tab
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: item.symbol)
                            .font(.system(size: 18, weight: .regular))
                        Text(item.label)
                            .font(.smLabel)
                            .smTracking(1)
                    }
                    .foregroundStyle(selected == item.tab ? Color.smGoldSoft : Color.smTextTertiary)
                    .opacity(selected == item.tab ? 1 : 0.6)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .overlay(alignment: .top) {
                        if selected == item.tab {
                            Rectangle()
                                .fill(Color.smGoldSoft)
                                .frame(height: 2)
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .frame(height: 80)
        .background(Color.smBgSurface)
        .overlay(alignment: .top) {
            Divider().background(Color.smBorderDefault)
        }
    }
}

// MARK: - Profile Placeholder
struct ProfilePlaceholderView: View {
    var body: some View {
        ZStack {
            Color.smBgPrimary.ignoresSafeArea()
            Text("Profile")
                .font(.smH2)
                .foregroundStyle(Color.smTextPrimary)
        }
    }
}
