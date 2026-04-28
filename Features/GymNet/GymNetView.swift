import SwiftUI

// MARK: - GymNet Hub (node 3:252)
// Toggle tabs GymNetHub / Chat, Suggested Buddies, Featured Gym card, Local Groups
struct GymNetView: View {
    @EnvironmentObject private var router: AppRouter
    @State private var activeTab: GymNetTab = .gymnet

    enum GymNetTab { case gymnet, chat }

    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: "#1a1a1a").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 32) {
                    toggleTabs
                    suggestedBuddiesSection
                    featuredGymCard
                    localGroupsSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 80)
                .padding(.bottom, 128)
            }

            topBar
        }
        .onChange(of: activeTab) { _, tab in
            if tab == .chat {
                router.selectedTab = .gymnet
            }
        }
    }

    // MARK: Top bar
    private var topBar: some View {
        HStack {
            HStack(spacing: 8) {
                Image(systemName: "bolt.fill")
                    .foregroundStyle(Color.smGoldSoft)
                    .font(.system(size: 16))
                Text("SPOT-ME")
                    .font(.smH2)
                    .foregroundStyle(Color.smGoldSoft)
                    .smTracking(2.4)
            }
            Spacer()
            Circle()
                .fill(Color.smBgSurface)
                .frame(width: 40, height: 40)
                .overlay(Circle().stroke(Color.smGoldBorder.opacity(0.3)))
        }
        .padding(.horizontal, 20)
        .frame(height: 64)
        .background(Color.smBlack.opacity(0.95))
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderSubtle)
        }
    }

    // MARK: Toggle Tabs
    private var toggleTabs: some View {
        HStack(spacing: 0) {
            tabButton("GymNet Hub", tab: .gymnet)
            tabButton("Chat", tab: .chat)
        }
        .padding(5)
        .background(Color.smBgInput.opacity(0.5))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderElevated.opacity(0.5)))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    @ViewBuilder
    private func tabButton(_ title: String, tab: GymNetTab) -> some View {
        Button { activeTab = tab } label: {
            Text(title)
                .font(.system(size: 14, weight: activeTab == tab ? .medium : .thin))
                .foregroundStyle(activeTab == tab ? Color.smGoldDark : Color.smTextSecondary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(activeTab == tab ? Color.smGoldSoft : .clear)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: activeTab == tab ? Color.smGoldSoft.opacity(0.1) : .clear, radius: 4)
        }
        .buttonStyle(.plain)
    }

    // MARK: Suggested Buddies
    private var suggestedBuddiesSection: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("RECOMMENDATIONS")
                        .font(.smCaption)
                        .foregroundStyle(Color.smGoldSoft)
                        .smTracking(2.4)
                    Text("Suggested Buddies")
                        .font(.system(size: 32, weight: .thin))
                        .foregroundStyle(Color.smTextPrimary)
                }
                Spacer()
                Button {
                } label: {
                    Text("VIEW ALL")
                        .font(.smLabel)
                        .foregroundStyle(Color.smGoldSoft)
                        .smTracking(1)
                }
            }

            VStack(spacing: 24) {
                buddyCard(name: "Marcus V.", sport: "Powerlifting", distance: "3 mi", match: "98% Match", isPrimary: true)
                buddyCard(name: "Sarah Chen", sport: "HIIT • 2.2 mi", distance: "", match: "92% Match", isPrimary: false)
            }
        }
    }

    private func buddyCard(name: String, sport: String, distance: String, match: String, isPrimary: Bool) -> some View {
        VStack(spacing: 24) {
            HStack(spacing: 16) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.smBgSurface)
                    .frame(width: 64, height: 64)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderElevated.opacity(0.3)))

                VStack(alignment: .leading, spacing: 4) {
                    Text(name)
                        .font(.system(size: 18, weight: .light))
                        .foregroundStyle(.white)
                    HStack(spacing: 4) {
                        Text(sport + (distance.isEmpty ? "" : " • \(distance)"))
                            .font(.smCaption)
                            .foregroundStyle(Color.smTextSecondary)
                        Spacer()
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 10))
                            .foregroundStyle(Color.smGoldSoft)
                        Text(match)
                            .font(.smLabel)
                            .foregroundStyle(Color.smGoldSoft)
                    }
                }
            }

            Button {} label: {
                Text("SPOT THEM")
                    .font(.smBodySmall)
                    .smTracking(0.5)
                    .foregroundStyle(isPrimary ? Color.smGoldDark : Color.smGoldSoft)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(isPrimary ? Color.smGoldSoft : .clear)
                    .overlay(isPrimary ? nil : RoundedRectangle(cornerRadius: 8).stroke(Color.smGoldSoft))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .padding(25)
        .background(Color.smBorderElevated.opacity(0.4))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderElevated.opacity(0.5)))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    // MARK: Featured Gym Card
    private var featuredGymCard: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.smBgSurface)
                .frame(height: 240)

            LinearGradient(
                colors: [.black, .black.opacity(0.4), .clear],
                startPoint: .bottom,
                endPoint: .top
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 8) {
                Text("YOUR GYMS")
                    .font(.smLabel)
                    .foregroundStyle(Color.smGoldDark)
                    .smTracking(1)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.smGoldSoft)
                    .clipShape(RoundedRectangle(cornerRadius: 4))

                Text("Equinox Central")
                    .font(.smH2)
                    .foregroundStyle(.white)

                Text("Connect with 142 active members currently training at your home location. Join specialized group sessions or find a partner for your split.")
                    .font(.smBody)
                    .foregroundStyle(Color.smTextSecondary)
                    .lineSpacing(4)
                    .lineLimit(3)

                HStack(spacing: 6) {
                    ForEach(["#HIIT-FRIDAYS","#MORNING-CREW","#LEG-DAY-ONLY"], id: \.self) { tag in
                        Text(tag)
                            .font(.smLabel)
                            .foregroundStyle(Color.smTextPrimary)
                            .padding(.horizontal, 9)
                            .padding(.vertical, 3)
                            .background(Color.smBgInput)
                            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.smBorderElevated))
                            .clipShape(RoundedRectangle(cornerRadius: 4))
                    }
                }

                Button {} label: {
                    Text("ENTER GYMNET")
                        .font(.smCaption)
                        .foregroundStyle(Color.smGoldDark)
                        .smTracking(0.5)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 10)
                        .background(Color.smGoldSoft)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .padding(.top, 4)
            }
            .padding(25)
        }
    }

    // MARK: Local Groups
    private var localGroupsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 4) {
                Text("NEARBY")
                    .font(.smCaption)
                    .foregroundStyle(Color.smGoldSoft)
                    .smTracking(2)
                Text("Local Groups")
                    .font(.system(size: 32, weight: .thin))
                    .foregroundStyle(Color.smTextPrimary)
            }

            VStack(spacing: 0) {
                localGroupRow(icon: "figure.run", name: "Morning Runners", detail: "12 active • 0.8 mi")
                Divider().background(Color.smBorderDefault)
                localGroupRow(icon: "dumbbell.fill", name: "Barbell Club", detail: "40 active • 1.5 mi")
                Divider().background(Color.smBorderDefault)
                localGroupRow(icon: "figure.mind.and.body", name: "Zen Warriors", detail: "8 active • 2.3 mi")
            }
            .background(Color.smBgSurface)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderDefault))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            Button {} label: {
                HStack(spacing: 4) {
                    Text("EXPLORE MORE")
                        .font(.smCaption)
                        .foregroundStyle(Color.smGoldSoft)
                        .smTracking(0.5)
                    Image(systemName: "arrow.right")
                        .font(.system(size: 10))
                        .foregroundStyle(Color.smGoldSoft)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
            }
        }
    }

    private func localGroupRow(icon: String, name: String, detail: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(Color.smGoldSoft)
                .frame(width: 40, height: 40)
                .background(Color.smBgInput)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 2) {
                Text(name)
                    .font(.smBodySmall)
                    .foregroundStyle(Color.smTextPrimary)
                Text(detail)
                    .font(.smCaption)
                    .foregroundStyle(Color.smTextTertiary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 12))
                .foregroundStyle(Color.smTextTertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

#Preview {
    GymNetView()
        .environmentObject(AppRouter())
}
