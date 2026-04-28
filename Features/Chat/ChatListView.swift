import SwiftUI

// MARK: - Chat List (node 4:992)
// Conversation list with GymNet Hub / Chat toggle tabs
struct ChatListView: View {
    @State private var activeTab: ListTab = .chat
    @State private var searchText = ""
    @State private var selectedChat: ChatContact? = nil

    enum ListTab { case gymnet, chat }

    private let conversations: [ChatContact] = [
        .init(id: 1, name: "Marcus Silva", preview: "Ready for the heavy leg session today? Spotting you at 5.", time: "12:45 PM", isOnline: true, unreadCount: 1),
        .init(id: 2, name: "Sarah Chen",   preview: "That protein shake recipe you shared is amazing!", time: "Yesterday", isOnline: false, unreadCount: 0),
        .init(id: 3, name: "Powerhouse Crew", preview: "Alex: New PR today everyone! 220kg on deadlift...", time: "Tue", isOnline: false, unreadCount: 0),
        .init(id: 4, name: "Jordan Blake", preview: "Can we push our morning run to 7 AM instead?", time: "Mon", isOnline: false, unreadCount: 0),
        .init(id: 5, name: "GymNet Support", preview: "Your premium membership has been renewed. Let's work!", time: "Sep 12", isOnline: false, unreadCount: 0),
    ]

    var body: some View {
        ZStack(alignment: .top) {
            Color.smBgElevated.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    toggleTabs
                    searchBar
                    chatList
                }
                .padding(.horizontal, 20)
                .padding(.top, 80)
                .padding(.bottom, 186)
            }

            topBar

            // Compose FAB
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button {} label: {
                        Image(systemName: "pencil")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.black)
                            .frame(width: 56, height: 56)
                            .background(Color.smGold)
                            .clipShape(Circle())
                            .shadow(color: .black.opacity(0.25), radius: 50, y: 25)
                    }
                    .padding(.trailing, 24)
                    .padding(.bottom, 112)
                }
            }
        }
        .sheet(item: $selectedChat) { contact in
            ChatDetailView(contact: contact)
        }
    }

    // MARK: Top bar
    private var topBar: some View {
        HStack {
            HStack(spacing: 16) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.smGoldSoft)
                Text("Spot-Me")
                    .font(.smH3)
                    .foregroundStyle(Color.smGoldSoft)
                    .smTracking(-1)
            }
            Spacer()
            Circle()
                .fill(Color.smBgInput)
                .frame(width: 40, height: 40)
                .overlay(Circle().stroke(Color.smBorderDefault))
        }
        .padding(.horizontal, 20)
        .frame(height: 64)
        .background(Color.smBgPrimary)
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderDefault)
        }
    }

    // MARK: Toggle Tabs
    private var toggleTabs: some View {
        HStack(spacing: 0) {
            tabButton("GymNet Hub", tab: .gymnet)
            tabButton("Chat", tab: .chat)
        }
        .padding(5)
        .background(Color(hex: "#1a1c1c"))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderDefault))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    @ViewBuilder
    private func tabButton(_ label: String, tab: ListTab) -> some View {
        Button { activeTab = tab } label: {
            Text(label)
                .font(.smCaption)
                .smTracking(1.2)
                .foregroundStyle(activeTab == tab ? Color.smGold : Color.smTextTertiary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(activeTab == tab ? Color.smBgInput : .clear)
                .overlay(activeTab == tab ? RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderElevated) : nil)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: activeTab == tab ? .black.opacity(0.05) : .clear, radius: 1, y: 1)
        }
        .buttonStyle(.plain)
    }

    // MARK: Search
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 16))
                .foregroundStyle(Color.smTextPlaceholder)
                .frame(width: 32)
            TextField("Search conversations", text: $searchText)
                .font(.smBody)
                .foregroundStyle(Color.smTextPlaceholder)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 16)
        .frame(height: 56)
        .background(Color.smBgInput)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    // MARK: Conversation List
    @ViewBuilder
    private var chatList: some View {
        VStack(spacing: 4) {
            ForEach(conversations) { contact in
                Button {
                    selectedChat = contact
                } label: {
                    conversationRow(contact: contact)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func conversationRow(_ contact: ChatContact) -> some View {
        HStack(spacing: 16) {
            // Avatar
            ZStack(alignment: .bottomTrailing) {
                Circle()
                    .fill(Color.smBgInput)
                    .frame(width: 56, height: 56)
                    .overlay(
                        Circle().stroke(
                            contact.unreadCount > 0 ? Color.smGold : Color.smBorderDefault,
                            lineWidth: contact.unreadCount > 0 ? 2 : 1
                        )
                    )

                if contact.isOnline {
                    Circle()
                        .fill(Color.smGold)
                        .frame(width: 16, height: 16)
                        .overlay(Circle().stroke(Color(hex: "#1a1c1c"), lineWidth: 2))
                }
            }

            // Name + preview
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(contact.name)
                        .font(.smBody)
                        .foregroundStyle(Color.smTextPrimary)
                    Spacer()
                    Text(contact.time)
                        .font(.smLabel)
                        .foregroundStyle(contact.unreadCount > 0 ? Color.smGold : Color.smTextTertiary)
                }
                Text(contact.preview)
                    .font(.smBodySmall)
                    .foregroundStyle(contact.unreadCount > 0 ? Color.smTextPrimary : Color.smTextTertiary)
                    .lineLimit(1)
            }

            if contact.unreadCount > 0 {
                Circle()
                    .fill(Color.smGold)
                    .frame(width: 10, height: 10)
            }
        }
        .padding(17)
        .background(contact.unreadCount > 0
                    ? Color(hex: "#1a1c1c")
                    : Color.clear)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(contact.unreadCount > 0 ? Color.smBorderDefault : Color.clear)
        )
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - Data Model
struct ChatContact: Identifiable {
    let id: Int
    let name: String
    let preview: String
    let time: String
    let isOnline: Bool
    let unreadCount: Int
}

#Preview {
    ChatListView()
        .environmentObject(AppRouter())
}
