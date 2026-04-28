import SwiftUI

// MARK: - Onboarding – Set Your Matching Profile (node 4:1492)
// 4-section form: Basic Info → Training Focus → Availability → Bio & Photo
struct OnboardingView: View {
    @EnvironmentObject private var router: AppRouter

    @State private var name = ""
    @State private var selectedAge = "Select Age"
    @State private var primaryGym = ""
    @State private var trainingFocus: Set<String> = []
    @State private var availability: Set<String> = []
    @State private var bio = ""

    private let focusOptions = ["CHEST","ARMS","CARDIO","FULL BODY","LEGS","BACK","YOGA","SHOULDERS","STRENGTH","FAT LOSS","MUSCLE GAIN"]
    private let days = ["M","T","W","T","F","S","S"]

    var body: some View {
        ZStack(alignment: .top) {
            Color(hex: "#121212").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 48) {
                    headerSection
                    section01BasicInfo
                    section02TrainingFocus
                    section03Availability
                    section04BioPhoto
                    profilePreview
                    continueButton
                }
                .padding(.horizontal, 24)
                .padding(.top, 96)
                .padding(.bottom, 128)
            }
        }
        .preferredColorScheme(.dark)
    }

    // MARK: Header
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("ONBOARDING")
                .font(.smBodySmall)
                .foregroundStyle(Color.smGoldSoft)
                .smTracking(3.2)
            Text("SET YOUR MATCHING\nPROFILE")
                .font(.system(size: 32, weight: .light))
                .foregroundStyle(.white)
                .smTracking(-0.64)
            Text("Configure your athletic identity. This data powers our neural matching engine to find your perfect training partner.")
                .font(.system(size: 18, weight: .light))
                .foregroundStyle(Color.smTextSecondary)
                .lineSpacing(6)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: Section 01 – Basic Info
    private var section01BasicInfo: some View {
        VStack(alignment: .leading, spacing: 24) {
            sectionHeader(number: "01", title: "BASIC INFO")

            VStack(spacing: 24) {
                onboardingInput(label: "YOUR NAME", placeholder: "e.g. Alex Rivera", text: $name)

                VStack(alignment: .leading, spacing: 8) {
                    Text("AGE")
                        .font(.smLabel)
                        .foregroundStyle(Color.smTextTertiary)
                        .smTracking(1)
                    Menu {
                        ForEach(18..<60) { age in
                            Button("\(age)") { selectedAge = "\(age)" }
                        }
                    } label: {
                        HStack {
                            Text(selectedAge)
                                .font(.smBody)
                                .foregroundStyle(Color.smTextPlaceholder)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .font(.system(size: 12))
                                .foregroundStyle(Color.smTextPlaceholder)
                        }
                        .padding(17)
                        .background(Color.smBgSurface)
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderDefault))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }

                onboardingInput(label: "PRIMARY GYM LOCATION", placeholder: "Select a facility", text: $primaryGym, icon: "location")
            }
        }
    }

    // MARK: Section 02 – Training Focus
    private var section02TrainingFocus: some View {
        VStack(alignment: .leading, spacing: 24) {
            sectionHeader(number: "02", title: "TRAINING FOCUS")
            tagSelector(options: focusOptions, selected: $trainingFocus)
        }
    }

    // MARK: Section 03 – Availability
    private var section03Availability: some View {
        VStack(alignment: .leading, spacing: 24) {
            sectionHeader(number: "03", title: "AVAILABILITY")

            HStack(spacing: 8) {
                ForEach(days, id: \.self) { day in
                    Button {
                        if availability.contains(day) { availability.remove(day) }
                        else { availability.insert(day) }
                    } label: {
                        Text(day)
                            .font(.smBodySmall)
                            .foregroundStyle(availability.contains(day) ? Color.smGoldDark : Color.smTextPrimary)
                            .frame(width: 38, height: 38)
                            .background(availability.contains(day) ? Color.smGoldSoft : Color.smBgSurface)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.smBorderDefault, lineWidth: availability.contains(day) ? 0 : 1))
                    }
                    .buttonStyle(.plain)
                }
            }

            Menu {
                Text("Morning (6–10 AM)")
                Text("Afternoon (12–3 PM)")
                Text("Evening (6–9 PM)")
            } label: {
                HStack {
                    Text("Preferred Time Slot")
                        .font(.smBody)
                        .foregroundStyle(Color.smTextPlaceholder)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.smTextPlaceholder)
                }
                .padding(17)
                .background(Color.smBgSurface)
                .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderDefault))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }

    // MARK: Section 04 – Bio & Photo
    private var section04BioPhoto: some View {
        VStack(alignment: .leading, spacing: 24) {
            sectionHeader(number: "04", title: "BIO & PHOTO")

            // Photo upload
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.smBgSurface)
                    .frame(height: 200)
                VStack(spacing: 8) {
                    Image(systemName: "camera")
                        .font(.system(size: 28))
                        .foregroundStyle(Color.smTextTertiary)
                    Text("UPLOAD PROFILE PHOTO")
                        .font(.smLabel)
                        .foregroundStyle(Color.smTextTertiary)
                        .smTracking(1)
                }
            }

            // Bio text
            ZStack(alignment: .topLeading) {
                TextEditor(text: $bio)
                    .font(.smBody)
                    .foregroundStyle(Color.smTextSecondary)
                    .scrollContentBackground(.hidden)
                    .frame(height: 120)
                    .padding(16)
                    .background(Color.smBgSurface)
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderDefault))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                if bio.isEmpty {
                    Text("Tell your future partners about your lifting style, goals, and mindset...")
                        .font(.smBody)
                        .foregroundStyle(Color.smTextPlaceholder)
                        .padding(.horizontal, 20)
                        .padding(.top, 24)
                        .allowsHitTesting(false)
                }
            }
        }
    }

    // MARK: Profile Preview
    private var profilePreview: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("PROFILE PREVIEW")
                    .font(.smLabel)
                    .foregroundStyle(Color.smTextSecondary)
                    .smTracking(1)
                Spacer()
                Image(systemName: "eye")
                    .foregroundStyle(Color.smTextTertiary)
            }

            ZStack(alignment: .bottomLeading) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.smBgSurface)
                    .frame(height: 240)

                LinearGradient(
                    colors: [.black, .clear],
                    startPoint: .bottom,
                    endPoint: .top
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(Color.smGoldSoft)
                            .font(.system(size: 10))
                        Text("VERIFIED ATHLETE")
                            .font(.smLabel)
                            .foregroundStyle(Color.smGoldSoft)
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.smGoldOverlay)
                    .clipShape(Capsule())

                    Text(name.isEmpty ? "ALEX RIVERA, 28" : name.uppercased())
                        .font(.smH1)
                        .foregroundStyle(.white)
                        .smTracking(-0.48)

                    HStack(spacing: 4) {
                        Image(systemName: "location.fill")
                            .font(.system(size: 10))
                            .foregroundStyle(Color.smGoldSoft)
                        Text("Equinox Central • 0.3mi")
                            .font(.smCaption)
                            .foregroundStyle(Color.smTextSecondary)
                    }

                    Text(bio.isEmpty
                         ? "\"Looking for a consistent partner for heavy compound sessions. I focus on strength and form. Let's hit some PRs together!\""
                         : "\"\(bio)\"")
                        .font(.smCaption)
                        .foregroundStyle(Color.smTextSecondary)
                        .lineLimit(3)

                    HStack(spacing: 6) {
                        ForEach(["CHEST","STRENGTH","FULL BODY"], id: \.self) { tag in
                            Text(tag)
                                .font(.smLabel)
                                .foregroundStyle(Color.smTextPrimary)
                                .padding(.horizontal, 9)
                                .padding(.vertical, 5)
                                .background(Color.smBgInput)
                                .overlay(RoundedRectangle(cornerRadius: 4).stroke(Color.smBorderElevated))
                                .clipShape(RoundedRectangle(cornerRadius: 4))
                        }
                    }
                }
                .padding(16)
            }
        }
    }

    // MARK: Continue Button
    private var continueButton: some View {
        VStack(spacing: 12) {
            Button {
                router.completeOnboarding()
            } label: {
                HStack(spacing: 8) {
                    Text("CONTINUE TO DASHBOARD")
                        .font(.smBodySmall)
                        .foregroundStyle(.black)
                        .smTracking(0.7)
                    Image(systemName: "arrow.right")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(.black)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(Color.smGoldSoft)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(color: Color.smGold.opacity(0.15), radius: 10, y: 4)
            }
            Text("STEP 1 OF 1 · 0% COMPLETE")
                .font(.smLabel)
                .foregroundStyle(Color.smTextTertiary)
                .smTracking(1)
        }
    }

    // MARK: Helpers
    @ViewBuilder
    private func sectionHeader(number: String, title: String) -> some View {
        HStack(spacing: 12) {
            Text(number)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.black)
                .frame(width: 32, height: 32)
                .background(Color.smGoldSoft)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            Text(title)
                .font(.smH3)
                .foregroundStyle(.white)
                .smTracking(-0.5)
        }
    }

    @ViewBuilder
    private func onboardingInput(
        label: String,
        placeholder: String,
        text: Binding<String>,
        icon: String? = nil
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.smLabel)
                .foregroundStyle(Color.smTextTertiary)
                .smTracking(1)
            HStack {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 12))
                        .foregroundStyle(Color.smTextPlaceholder)
                        .frame(width: 16)
                }
                TextField(placeholder, text: text)
                    .font(.smBody)
                    .foregroundStyle(Color.smTextPlaceholder)
                    .autocorrectionDisabled()
            }
            .padding(17)
            .background(Color.smBgSurface)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderDefault))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    @ViewBuilder
    private func tagSelector(options: [String], selected: Binding<Set<String>>) -> some View {
        FlowLayout(spacing: 8) {
            ForEach(options, id: \.self) { tag in
                Button {
                    if selected.wrappedValue.contains(tag) { selected.wrappedValue.remove(tag) }
                    else { selected.wrappedValue.insert(tag) }
                } label: {
                    Text(tag)
                        .font(.smCaption)
                        .foregroundStyle(selected.wrappedValue.contains(tag) ? Color.smGoldDark : Color.smTextPrimary)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(selected.wrappedValue.contains(tag) ? Color.smGoldSoft : Color.smBgInput)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.smBorderElevated, lineWidth: selected.wrappedValue.contains(tag) ? 0 : 1))
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

// MARK: - Simple Flow Layout
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = layout(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layout(proposal: ProposedViewSize(bounds.size), subviews: subviews)
        for (subview, frame) in zip(subviews, result.frames) {
            subview.place(at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY),
                          proposal: ProposedViewSize(frame.size))
        }
    }

    private func layout(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, frames: [CGRect]) {
        let maxWidth = proposal.width ?? 0
        var frames: [CGRect] = []
        var currentX: CGFloat = 0
        var currentY: CGFloat = 0
        var rowHeight: CGFloat = 0
        var totalHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if currentX + size.width > maxWidth, currentX > 0 {
                currentX = 0
                currentY += rowHeight + spacing
                rowHeight = 0
            }
            frames.append(CGRect(origin: CGPoint(x: currentX, y: currentY), size: size))
            rowHeight = max(rowHeight, size.height)
            currentX += size.width + spacing
            totalHeight = currentY + rowHeight
        }
        return (CGSize(width: maxWidth, height: totalHeight), frames)
    }
}

#Preview {
    OnboardingView()
        .environmentObject(AppRouter())
}
