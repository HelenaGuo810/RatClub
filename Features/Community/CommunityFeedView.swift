import SwiftUI

// MARK: - Community Feed (node 4:1347)
// Posts: "ALL POSTS", "BUDDY SEARCH", "PROGRESS", "LOCAL GYMS"
struct CommunityFeedView: View {
    @State private var selectedFilter = "ALL POSTS"
    private let filters = ["ALL POSTS","BUDDY SEARCH","PROGRESS","LOCAL GYMS"]

    var body: some View {
        ZStack(alignment: .top) {
            Color.smBgElevated.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    sectionTitle
                    filterBar
                    posts
                }
                .padding(.horizontal, 20)
                .padding(.top, 80)
                .padding(.bottom, 96)
            }

            topBar
        }
    }

    // MARK: Top bar
    private var topBar: some View {
        HStack {
            HStack(spacing: 16) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.smTextPrimary)
                HStack(spacing: 8) {
                    Image(systemName: "bolt.fill")
                        .foregroundStyle(Color.smGoldSoft)
                        .font(.system(size: 14))
                    Text("Spot-Me")
                        .font(.smH3)
                        .foregroundStyle(Color.smGoldSoft)
                        .smTracking(-1)
                }
            }
            Spacer()
            Circle()
                .fill(Color.smBgInput)
                .frame(width: 32, height: 32)
                .overlay(Circle().stroke(Color.smBorderElevated))
        }
        .padding(.horizontal, 20)
        .frame(height: 64)
        .background(Color.smBgPrimary)
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderDefault)
        }
    }

    // MARK: Title
    private var sectionTitle: some View {
        Text("Community")
            .font(.smH1)
            .foregroundStyle(Color.smTextPrimary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Filters
    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(filters, id: \.self) { f in
                    Button { selectedFilter = f } label: {
                        Text(f)
                            .font(.smCaption)
                            .smTracking(1.2)
                            .foregroundStyle(selectedFilter == f ? Color(hex: "#705e00") : Color.smTextPrimary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 5)
                            .background(selectedFilter == f ? Color.smGold : Color.smBgInput)
                            .overlay(Capsule().stroke(Color.smBorderDefault, lineWidth: selectedFilter == f ? 0 : 1))
                            .clipShape(Capsule())
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    // MARK: Feed Posts
    @ViewBuilder
    private var posts: some View {
        VStack(spacing: 16) {
            buddySearchCard(
                author: "Marcus J.",
                location: "Iron Paradise Gym",
                timeAgo: "24 mins ago",
                title: "Heavy Leg Day Partner?",
                body: "Looking for a spotter for 5x5 squats (315lb+). Pushing for a PR today. Consistency is key, let's crush it together.",
                tags: ["POWERLIFTING","LEGS","ADVANCED"],
                likes: 12
            )

            progressCard(
                author: "Elena S.",
                timeAgo: "1 hour ago",
                body: "Hit a new milestone! 12 weeks of consistent hybrid training. 5kg down, strength is at an all-time high. ⚡️",
                pr: "140kg",
                likes: 142,
                comments: 18
            )

            buddySearchCard(
                author: "David K.",
                location: "Riverside Track",
                timeAgo: "3 hours ago",
                title: "Tempo Run Partner?",
                body: "Looking for someone to join for a 10k tempo run tomorrow morning at 6 AM. Pace around 4:30 min/km.",
                tags: ["RUNNING","ENDURANCE","MORNING"],
                likes: 8
            )
        }
    }

    // MARK: Buddy Search Card
    private func buddySearchCard(
        author: String,
        location: String,
        timeAgo: String,
        title: String,
        body: String,
        tags: [String],
        likes: Int
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            // Header row
            HStack(alignment: .top) {
                HStack(spacing: 12) {
                    Circle()
                        .fill(Color.smBgInput)
                        .frame(width: 40, height: 40)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(author)
                            .font(.smBody)
                            .foregroundStyle(Color.smTextPrimary)
                        VStack(alignment: .leading, spacing: 0) {
                            Text(timeAgo + " • ")
                                .font(.smCaption)
                                .foregroundStyle(Color.smTextTertiary)
                            + Text(location)
                                .font(.smCaption)
                                .foregroundStyle(Color.smGoldSoft)
                        }
                    }
                }
                Spacer()
                // Badge
                VStack(alignment: .leading, spacing: 0) {
                    Text("BUDDY")
                    Text("SEARCH")
                }
                .font(.smLabel)
                .foregroundStyle(Color.smGoldSoft)
                .padding(.horizontal, 13)
                .padding(.vertical, 5)
                .background(Color.smGoldOverlay)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smGoldBorder))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }

            // Post title
            Text(title)
                .font(.smH2)
                .foregroundStyle(Color.smTextWarm)
                .padding(.top, 11)

            // Body
            Text(body)
                .font(.smBody)
                .foregroundStyle(Color.smTextSecondary)
                .lineSpacing(6)

            // Tags
            HStack(spacing: 4) {
                ForEach(tags, id: \.self) { tag in
                    Text(tag)
                        .font(.smLabel)
                        .foregroundStyle(Color.smTextPrimary)
                        .padding(.horizontal, 13)
                        .padding(.vertical, 5)
                        .background(Color.smBgInput)
                        .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.smBorderElevated))
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                }
            }
            .padding(.vertical, 12)

            Divider().background(Color.smBorderCard)

            // Action row
            HStack {
                HStack(spacing: 4) {
                    Image(systemName: "hand.thumbsup")
                        .font(.system(size: 16))
                        .foregroundStyle(Color.smTextTertiary)
                    Text("\(likes)")
                        .font(.smCaption)
                        .foregroundStyle(Color.smTextTertiary)
                        .smTracking(1.2)
                }
                Spacer()
                Button {} label: {
                    Text("MESSAGE")
                        .font(.smCaption)
                        .foregroundStyle(Color.smGoldDark)
                        .smTracking(1.2)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.smGold)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
            .padding(.top, 17)
        }
        .padding(17)
        .background(Color.smBgElevated)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderCard))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    // MARK: Progress Post Card
    private func progressCard(
        author: String,
        timeAgo: String,
        body: String,
        pr: String,
        likes: Int,
        comments: Int
    ) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            HStack(spacing: 12) {
                Circle()
                    .fill(Color.smBgInput)
                    .frame(width: 40, height: 40)
                VStack(alignment: .leading, spacing: 2) {
                    Text(author)
                        .font(.smBody)
                        .foregroundStyle(Color.smTextPrimary)
                    Text(timeAgo)
                        .font(.smCaption)
                        .foregroundStyle(Color.smTextTertiary)
                }
            }
            .padding(.horizontal, 16)
            .padding(.top, 16)

            // Body text
            Text(body)
                .font(.smBody)
                .foregroundStyle(Color.smTextSecondary)
                .lineSpacing(6)
                .padding(.horizontal, 16)
                .padding(.top, 12)

            // Progress image placeholder + PR badge
            ZStack(alignment: .bottomTrailing) {
                Rectangle()
                    .fill(Color.smBgInput)
                    .frame(height: 348)
                    .opacity(0.8)

                VStack(alignment: .leading, spacing: 2) {
                    Text("NEW PR")
                        .font(.smLabel)
                        .foregroundStyle(Color.smGoldSoft)
                    Text(pr)
                        .font(.smH3)
                        .foregroundStyle(.white)
                }
                .padding(13)
                .background(Color.smBgPrimary.opacity(0.8).blur(radius: 6))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderElevated))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(16)
            }

            // Action row
            HStack {
                HStack(spacing: 24) {
                    HStack(spacing: 4) {
                        Image(systemName: "heart")
                            .font(.system(size: 16))
                            .foregroundStyle(Color.smTextTertiary)
                        Text("\(likes)")
                            .font(.smCaption)
                            .foregroundStyle(Color.smTextTertiary)
                    }
                    HStack(spacing: 4) {
                        Image(systemName: "bubble.left")
                            .font(.system(size: 16))
                            .foregroundStyle(Color.smTextTertiary)
                        Text("\(comments)")
                            .font(.smCaption)
                            .foregroundStyle(Color.smTextTertiary)
                    }
                }
                Spacer()
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 16))
                    .foregroundStyle(Color.smTextTertiary)
            }
            .padding(16)
        }
        .background(Color.smBgElevated)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderCard))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    CommunityFeedView()
        .environmentObject(AppRouter())
}
