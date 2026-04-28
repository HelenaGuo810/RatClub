import SwiftUI

// MARK: - AI Enhanced Chat (node 4:618)
// Chat thread with AI-suggested invite card and smart reply chips
struct ChatDetailView: View {
    let contact: ChatContact
    @Environment(\.dismiss) private var dismiss

    @State private var messageText = ""
    @State private var showAISuggestion = true

    private let messages: [ChatMessage] = [
        .init(id: 1, text: "Yo! Seeing you're hitting Peak Performance Gym tonight. I'm doing a heavy leg session at 7 PM. You in for a spot?", isOutgoing: false, time: "18:42"),
        .init(id: 2, text: "Definitely. Been looking to push my squat max. 7 PM works perfectly for me.", isOutgoing: true, time: "18:45"),
        .init(id: 3, text: "Sick. I'll bring the straps. Let's aim for that 3-plate milestone.", isOutgoing: false, time: "18:46"),
    ]

    private let smartReplies = ["See you there ⚡️", "What's the plan?", "Can we do 7:15?"]

    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: "#121414").ignoresSafeArea()

            VStack(spacing: 0) {
                topBar
                messageList
                bottomBar
            }
        }
        .navigationBarHidden(true)
        .preferredColorScheme(.dark)
    }

    // MARK: Top Bar
    private var topBar: some View {
        HStack(spacing: 16) {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.smTextPrimary)
            }

            HStack(spacing: 12) {
                Circle()
                    .fill(Color.smBgSurface)
                    .frame(width: 40, height: 40)
                    .overlay(Circle().stroke(Color.smBorderElevated))

                VStack(alignment: .leading, spacing: 0) {
                    Text(contact.name)
                        .font(.smBody)
                        .foregroundStyle(Color.smGoldSoft)
                        .smTracking(-0.4)
                    Text("LAST SEEN 12M AGO")
                        .font(.smLabel)
                        .foregroundStyle(Color.smTextTertiary)
                        .smTracking(1)
                }
            }

            Spacer()

            HStack(spacing: 16) {
                Image(systemName: "phone")
                    .font(.system(size: 16))
                    .foregroundStyle(Color.smTextPrimary)
                Image(systemName: "ellipsis")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.smTextPrimary)
                    .rotationEffect(.degrees(90))
            }
        }
        .padding(.horizontal, 20)
        .frame(height: 64)
        .background(Color.smBgPrimary)
        .overlay(alignment: .bottom) {
            Divider().background(Color.smBorderDefault)
        }
    }

    // MARK: Message List
    private var messageList: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {
                // Date divider
                Text("Today, Oct 24")
                    .font(.smLabel)
                    .foregroundStyle(Color.smTextPlaceholder)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(Color(hex: "#1e2020"))
                    .clipShape(Capsule())

                ForEach(messages) { msg in
                    messageRow(msg)
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .padding(.bottom, 310)
        }
    }

    @ViewBuilder
    private func messageRow(_ msg: ChatMessage) -> some View {
        HStack {
            if msg.isOutgoing { Spacer(minLength: 60) }

            VStack(alignment: msg.isOutgoing ? .trailing : .leading, spacing: 8) {
                Text(msg.text)
                    .font(.smBody)
                    .foregroundStyle(msg.isOutgoing ? Color.smGoldDark : Color.smTextPrimary)
                    .lineSpacing(6)
                Text(msg.time)
                    .font(.smLabel)
                    .foregroundStyle(msg.isOutgoing ? Color.smGoldDark.opacity(0.7) : Color.smTextTertiary)
            }
            .padding(.horizontal, 17)
            .padding(.vertical, 17)
            .background(
                msg.isOutgoing
                ? Color.smGold
                : Color(hex: "#1e2020")
            )
            .overlay(
                !msg.isOutgoing
                ? RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(Color.smBorderCard)
                : nil
            )
            .clipShape(
                msg.isOutgoing
                ? .rect(topLeadingRadius: 16, bottomLeadingRadius: 16, bottomTrailingRadius: 4, topTrailingRadius: 16)
                : .rect(topLeadingRadius: 16, bottomLeadingRadius: 4, bottomTrailingRadius: 16, topTrailingRadius: 16)
            )

            if !msg.isOutgoing { Spacer(minLength: 60) }
        }
        .frame(maxWidth: .infinity, alignment: msg.isOutgoing ? .trailing : .leading)
    }

    // MARK: Bottom Bar (AI + Input)
    private var bottomBar: some View {
        VStack(spacing: 16) {
            if showAISuggestion {
                aiSuggestionCard
            }

            // Smart reply chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(smartReplies, id: \.self) { reply in
                        Button {
                            messageText = reply
                        } label: {
                            Text(reply)
                                .font(.smCaption)
                                .foregroundStyle(Color.smTextPrimary)
                                .padding(.horizontal, 17)
                                .padding(.vertical, 9)
                                .background(Color.smBgChip)
                                .overlay(Capsule().stroke(Color.smBorderElevated))
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            // Input row
            HStack(spacing: 12) {
                Button {} label: {
                    Image(systemName: "plus")
                        .font(.system(size: 16))
                        .foregroundStyle(Color.smTextSecondary)
                        .frame(width: 40, height: 40)
                }

                HStack {
                    TextField("Message \(contact.name)...", text: $messageText)
                        .font(.smBody)
                        .foregroundStyle(Color.smTextPlaceholder)
                        .autocorrectionDisabled()
                    Button {} label: {
                        Image(systemName: "waveform")
                            .font(.system(size: 16))
                            .foregroundStyle(Color.smTextPlaceholder)
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 48)
                .background(Color.smBgChip)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Button {} label: {
                    Image(systemName: "arrow.up")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.black)
                        .frame(width: 48, height: 48)
                        .background(Color.smGold)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 16)
        .padding(.bottom, 32)
        .background(
            Color(hex: "#1e2020").opacity(0.8)
                .background(.ultraThinMaterial)
        )
        .overlay(alignment: .top) {
            Divider().background(Color.smBorderCard)
        }
    }

    // MARK: AI Suggestion Card
    private var aiSuggestionCard: some View {
        VStack(spacing: 12) {
            // Header
            HStack(spacing: 8) {
                Image(systemName: "sparkles")
                    .font(.system(size: 10))
                    .foregroundStyle(Color.smGoldSoft)
                Text("AI SUGGESTED INVITE")
                    .font(.smLabel)
                    .foregroundStyle(Color.smGoldSoft)
                    .smTracking(0.5)
                Spacer()
            }

            // Content
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Heavy Leg Session")
                        .font(.smBody)
                        .foregroundStyle(Color.smTextPrimary)

                    HStack(spacing: 12) {
                        HStack(spacing: 4) {
                            Image(systemName: "clock")
                                .font(.system(size: 8))
                                .foregroundStyle(Color.smTextSecondary)
                            Text("Today,\n7:00 PM")
                                .font(.smBodySmall)
                                .foregroundStyle(Color.smTextSecondary)
                                .lineSpacing(2)
                        }
                        HStack(spacing: 4) {
                            Image(systemName: "location")
                                .font(.system(size: 8))
                                .foregroundStyle(Color.smTextSecondary)
                            Text("Peak\nPerformance")
                                .font(.smBodySmall)
                                .foregroundStyle(Color.smTextSecondary)
                                .lineSpacing(2)
                        }
                    }
                }
                Spacer()
                Button {} label: {
                    Text("SEND INVITE")
                        .font(.system(size: 11))
                        .foregroundStyle(Color.smGoldDark)
                        .smTracking(0.5)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.smGold)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .padding(17)
        .background(Color(hex: "#282a2b"))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smGoldBorder))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: .black.opacity(0.25), radius: 50, y: 25)
    }
}

// MARK: - Data Model
struct ChatMessage: Identifiable {
    let id: Int
    let text: String
    let isOutgoing: Bool
    let time: String
}

#Preview {
    ChatDetailView(contact: .init(id: 1, name: "Alex Rivers", preview: "", time: "", isOnline: true, unreadCount: 0))
        .environmentObject(AppRouter())
}
