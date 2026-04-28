import SwiftUI

// MARK: - Landing Screen (node 4:506)
// "Find Your Perfect Gym Buddy" – hero, CTA buttons, stats, bento grid
struct LandingView: View {
    @EnvironmentObject private var router: AppRouter
    @State private var showLogin = false
    @State private var showSignUp = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color.smBlack.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        heroSection
                        bentoGridSection
                        footerSection
                    }
                }

                topBar
            }
            .navigationDestination(isPresented: $showLogin)  { LoginView() }
            .navigationDestination(isPresented: $showSignUp) { SignUpView() }
        }
        .preferredColorScheme(.dark)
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
            Button { showLogin = true } label: {
                Text("LOG IN")
                    .font(.smBody)
                    .foregroundStyle(Color.smTextSecondary)
            }
        }
        .padding(.horizontal, 20)
        .frame(height: 64)
        .background(Color.smBlack)
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderSubtle)
        }
    }

    // MARK: Hero
    private var heroSection: some View {
        VStack(alignment: .leading, spacing: 24) {
            // Elite badge
            Text("ELITE MATCHMAKING")
                .font(.smCaption)
                .foregroundStyle(Color.smGoldSoft)
                .smTracking(1.2)
                .padding(.horizontal, 13)
                .padding(.vertical, 5)
                .background(Color.smGoldOverlay)
                .overlay(RoundedRectangle(cornerRadius: 999).stroke(Color.smGoldBorder))
                .clipShape(Capsule())

            // Headline
            VStack(alignment: .leading, spacing: 0) {
                Text("FIND YOUR")
                    .font(.system(size: 48, weight: .regular))
                    .foregroundStyle(Color.smTextWarm)
                    .smTracking(-1.92)
                Text("PERFECT ")
                    .font(.system(size: 48, weight: .regular))
                    .foregroundStyle(Color.smTextWarm)
                    .smTracking(-1.92)
                + Text("GYM\nBUDDY")
                    .font(.system(size: 48, weight: .regular))
                    .foregroundStyle(Color.smGold)
                    .smTracking(-1.92)
            }

            // Subtitle
            Text("Stop training alone. Spot-Me connects you with partners who match your energy, schedule, and strength goals. Engineered for high-octane performance.")
                .font(.smBodyLarge)
                .foregroundStyle(Color.smTextSecondary)
                .lineSpacing(6)

            // CTAs
            VStack(spacing: 12) {
                Button { showSignUp = true } label: {
                    Text("START MATCHING")
                        .font(.smCaption.weight(.semibold))
                        .smTracking(1.4)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.smGold)
                        .foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }

                Button { showLogin = true } label: {
                    Text("I ALREADY HAVE AN ACCOUNT")
                        .font(.smCaption.weight(.semibold))
                        .smTracking(1.4)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(Color.black.opacity(0.5))
                        .foregroundStyle(.white)
                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.smBorderSubtle))
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
            }

            // Social proof
            HStack(spacing: 16) {
                HStack(spacing: -12) {
                    ForEach(0..<3) { _ in
                        Circle()
                            .fill(Color.smBgSurface)
                            .frame(width: 40, height: 40)
                            .overlay(Circle().stroke(Color.smBlack, lineWidth: 2))
                    }
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("12,400+ ACTIVE MEMBERS")
                        .font(.smBodySmall)
                        .foregroundStyle(Color.smGold)
                        .smTracking(0.7)
                    Text("FINDING REPS NATIONWIDE")
                        .font(.smCaption)
                        .foregroundStyle(Color.smTextTertiary)
                        .smTracking(1)
                }
            }
            .padding(.leading, 18)
            .overlay(alignment: .leading) {
                Rectangle()
                    .fill(Color.smGoldSoft)
                    .frame(width: 2)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 88)
        .padding(.bottom, 40)
    }

    // MARK: Bento Grid
    private var bentoGridSection: some View {
        VStack(spacing: 16) {
            // Community Hubs card
            ZStack(alignment: .bottomLeading) {
                Color.smBgSurface
                LinearGradient(
                    colors: [.black, .black.opacity(0.4), .clear],
                    startPoint: .bottom, endPoint: .top
                )
                VStack(alignment: .leading, spacing: 8) {
                    Text("GYMNET LIVE")
                        .font(.smLabel)
                        .foregroundStyle(.black)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.smGold)
                    Text("COMMUNITY HUBS")
                        .font(.smBody)
                        .foregroundStyle(.white)
                        .smTracking(0.5)
                    Text("Join verified gyms and find partners on-site instantly with GymNet.")
                        .font(.smBody)
                        .foregroundStyle(Color.smTextSecondary)
                }
                .padding(25)
            }
            .frame(height: 153)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.smBorderSubtle))

            // Matching accuracy card
            ZStack {
                Color.smBgSurface
                VStack(spacing: 8) {
                    ZStack {
                        Circle()
                            .stroke(Color(hex: "#353535"), lineWidth: 4)
                            .frame(width: 64, height: 64)
                        Circle()
                            .trim(from: 0, to: 0.85)
                            .stroke(Color.smGoldSoft, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                            .frame(width: 64, height: 64)
                            .rotationEffect(.degrees(-90))
                        Image(systemName: "bolt.fill")
                            .foregroundStyle(Color.smGoldSoft)
                            .font(.system(size: 16))
                    }
                    Text("85%")
                        .font(.smBody)
                        .foregroundStyle(.white)
                    Text("MATCHING ACCURACY")
                        .font(.smLabel)
                        .foregroundStyle(Color.smTextTertiary)
                        .smTracking(1)
                }
            }
            .frame(height: 169)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.smBorderSubtle))

            // Top ranked card
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("TOP RANKED APP")
                        .font(.smBody)
                        .foregroundStyle(.black)
                    Text("FITNESS TECH AWARDS 2024")
                        .font(.smCaption)
                        .foregroundStyle(.black.opacity(0.6))
                }
                Spacer()
                Image(systemName: "star.fill")
                    .foregroundStyle(.black)
                    .font(.system(size: 20))
            }
            .padding(24)
            .frame(height: 122)
            .background(Color.smGold)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 64)
    }

    // MARK: Footer
    private var footerSection: some View {
        VStack(spacing: 40) {
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "bolt.fill")
                        .foregroundStyle(Color.smGoldSoft)
                        .font(.system(size: 14))
                    Text("SPOT-ME")
                        .font(.smH3)
                        .foregroundStyle(Color.smGoldSoft)
                        .smTracking(2)
                }
                Spacer()
                HStack(spacing: 40) {
                    Text("PRIVACY").font(.smCaption).foregroundStyle(Color.smTextTertiary).smTracking(0.5)
                    Text("TERMS").font(.smCaption).foregroundStyle(Color.smTextTertiary).smTracking(0.5)
                }
            }
            Text("© 2024 SPOT-ME TECH INDUSTRIES. HIGH PERFORMANCE TRAINING.")
                .font(.smLabel)
                .foregroundStyle(Color.smTextPlaceholder)
                .smTracking(2)
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 40)
        .background(Color.smBlack)
        .overlay(alignment: .top) {
            Divider().background(Color.smBorderSubtle)
        }
    }
}

#Preview {
    LandingView()
        .environmentObject(AppRouter())
}
