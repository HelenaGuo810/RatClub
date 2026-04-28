import SwiftUI
import MapKit

// MARK: - Matching Map (node 4:1093)
// Map canvas with user pin, search/filter bar, floating buddy card, "Request Match" CTA
struct MatchingMapView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
    )
    @State private var searchText = ""
    @State private var activeFilter = "WITHIN 5MI"
    private let filters = ["WITHIN 5MI","POWERLIFTING","90%+ MATCH","NOW TRAINING"]

    var body: some View {
        ZStack(alignment: .top) {
            // Map
            Map(coordinateRegion: $region)
                .ignoresSafeArea()
                .colorScheme(.dark)

            // Dark gradient overlay at top & bottom
            VStack {
                LinearGradient(colors: [.black, .clear], startPoint: .top, endPoint: .bottom)
                    .frame(height: 200)
                Spacer()
                LinearGradient(colors: [.clear, .black.opacity(0.9)], startPoint: .top, endPoint: .bottom)
                    .frame(height: 300)
            }
            .ignoresSafeArea()
            .allowsHitTesting(false)

            VStack(spacing: 0) {
                topBar
                searchFilterBar
                Spacer()
                buddyCard
                    .padding(.horizontal, 20)
                    .padding(.bottom, 96)
            }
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
            Circle()
                .fill(Color.smBgSurface)
                .frame(width: 40, height: 40)
                .overlay(Circle().stroke(Color.smGoldBorder.opacity(0.3)))
        }
        .padding(.horizontal, 20)
        .frame(height: 64)
        .background(Color.smBlack.opacity(0.8).blur(radius: 6))
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderSubtle)
        }
    }

    // MARK: Search + Filters
    private var searchFilterBar: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 16))
                    .foregroundStyle(Color.smTextPlaceholder)
                TextField("Find training partners near you...", text: $searchText)
                    .font(.smBody)
                    .foregroundStyle(Color.smTextPlaceholder)
                    .autocorrectionDisabled()
            }
            .padding(.horizontal, 16)
            .frame(height: 50)
            .background(Color(hex: "#0e0e0e"))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white.opacity(0.2)))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            // Filter chips – horizontal scroll
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(filters, id: \.self) { filter in
                        Button {
                            activeFilter = filter
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: filterIcon(for: filter))
                                    .font(.system(size: 10))
                                Text(filter)
                                    .font(.smCaption)
                                    .smTracking(0.7)
                            }
                            .foregroundStyle(activeFilter == filter ? Color.smBlack : Color.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 7)
                            .background(activeFilter == filter ? Color.smGoldSoft : Color(hex: "#1f1f1f"))
                            .overlay(Capsule().stroke(Color.smBorderSubtle, lineWidth: activeFilter == filter ? 0 : 1))
                            .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 13)
        .background(Color.smBlack.opacity(0.8).blur(radius: 6))
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderSubtle)
        }
    }

    private func filterIcon(for filter: String) -> String {
        switch filter {
        case "WITHIN 5MI": return "location.fill"
        case "POWERLIFTING": return "dumbbell.fill"
        case "90%+ MATCH": return "bolt.fill"
        default: return "figure.run"
        }
    }

    // MARK: Buddy Card
    private var buddyCard: some View {
        VStack(spacing: 24) {
            HStack(spacing: 24) {
                // Avatar with match badge
                ZStack(alignment: .bottomTrailing) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.smBgSurface)
                        .frame(width: 80, height: 80)
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smGoldSoft.opacity(0.5)))

                    Text("98% MATCH")
                        .font(.smLabel)
                        .foregroundStyle(.black)
                        .smTracking(-0.5)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(Color.smGoldSoft)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                        .offset(x: 8, y: 8)
                }

                // Info
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Marcus Vane")
                                .font(.smH2)
                                .foregroundStyle(.white)
                                .smTracking(-0.24)
                            HStack(spacing: 4) {
                                Image(systemName: "location.fill")
                                    .font(.system(size: 8))
                                    .foregroundStyle(Color.smTextSecondary)
                                Text("0.8 MILES AWAY")
                                    .font(.smLabel)
                                    .foregroundStyle(Color.smTextSecondary)
                                    .smTracking(0.7)
                            }
                        }
                        Spacer()
                        // Star button
                        Image(systemName: "star.fill")
                            .foregroundStyle(Color.smGoldSoft)
                            .font(.system(size: 16))
                            .frame(width: 38, height: 37)
                            .background(Color.smBgSurface)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderDefault))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }

                    // Tags
                    HStack(spacing: 4) {
                        smTag("DEADLIFT: 405LB")
                        smTag("MORNING SESSIONS")
                    }
                }
            }

            // Request Match CTA
            Button {} label: {
                HStack(spacing: 8) {
                    Image(systemName: "person.badge.plus")
                        .font(.system(size: 16))
                    Text("REQUEST MATCH")
                        .font(.smButtonLarge)
                        .smTracking(-0.6)
                }
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.smGoldSoft)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: Color.smGold.opacity(0.15), radius: 10, y: 4)
            }
        }
        .padding(25)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(hex: "#1b1b1b").opacity(0.95))
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.white.opacity(0.1)))
        )
        .shadow(color: .black.opacity(0.25), radius: 50, y: 25)
    }

    private func smTag(_ text: String) -> some View {
        Text(text)
            .font(.smLabel)
            .foregroundStyle(Color.smTextPrimary)
            .smTracking(0.5)
            .padding(.horizontal, 9)
            .padding(.vertical, 3)
            .background(Color.smBgSurface)
            .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.smBorderSubtle))
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

#Preview {
    MatchingMapView()
        .environmentObject(AppRouter())
}
