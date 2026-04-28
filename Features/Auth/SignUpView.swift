import SwiftUI

// MARK: - Sign Up Screen (node 4:843)
// "Create Your Account – Join the elite network of performance athletes."
struct SignUpView: View {
    @EnvironmentObject private var router: AppRouter
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        ZStack {
            Color.smBlack.ignoresSafeArea()

            // Faint background gym texture
            Color.smBlack.opacity(0.8).ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    // Card
                    VStack(alignment: .leading, spacing: 40) {
                        // Heading
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Create Your\nAccount")
                                .font(.system(size: 48, weight: .regular))
                                .foregroundStyle(Color.smGoldSoft)
                                .smTracking(-1.92)
                                .lineSpacing(4)
                            Text("Join the elite network of performance athletes.")
                                .font(.smBody)
                                .foregroundStyle(Color.smTextCream)
                                .lineSpacing(4)
                        }

                        // Form
                        VStack(spacing: 24) {
                            signupField(label: "YOUR NAME", placeholder: "John Doe", text: $name, icon: "person")
                            signupField(label: "EMAIL ADDRESS", placeholder: "athlete@spotme.io", text: $email, icon: "envelope")
                            signupField(label: "CREATE PASSWORD", placeholder: "••••••••", text: $password, icon: "lock", isSecure: true)

                            // Status badge
                            HStack(spacing: 8) {
                                Circle()
                                    .fill(Color.smGoldSoft)
                                    .frame(width: 8, height: 8)
                                Text("READY TO DEPLOY")
                                    .font(.smBodySmall)
                                    .foregroundStyle(Color.smGoldSoft)
                                    .smTracking(0.7)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 4)
                            .background(Color.smGoldOverlay)
                            .clipShape(Capsule())

                            // CTA
                            Button {
                                router.logIn()
                            } label: {
                                Text("CREATE ACCOUNT")
                                    .font(.smBodySmall)
                                    .foregroundStyle(.black)
                                    .smTracking(-0.8)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(Color.smGoldSoft)
                                    .clipShape(RoundedRectangle(cornerRadius: 8))
                                    .shadow(color: Color.smGold.opacity(0.25), radius: 10, y: 4)
                            }
                        }

                        // Legal
                        Divider().background(Color.white.opacity(0.05))
                        Text("By continuing, you agree to the **Performance Terms** and **Data Protocols**.")
                            .font(.smBody)
                            .foregroundStyle(Color.smTextCream)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                    }
                    .padding(25)
                    .background(Color(hex: "#121212"))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderSubtle))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .shadow(color: Color.smGold.opacity(0.15), radius: 10, y: 4)

                    // Security / status tiles
                    HStack(spacing: 16) {
                        securityTile(icon: "lock.shield", label: "SECURITY", value: "256-BIT AES")
                        securityTile(icon: "bolt.fill", label: "STATUS", value: "SERVER LIVE")
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 60)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(Color.smTextPrimary)
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink("LOG IN") { LoginView() }
                    .font(.smBody)
                    .foregroundStyle(Color.smTextSecondary)
            }
        }
    }

    @ViewBuilder
    private func signupField(
        label: String,
        placeholder: String,
        text: Binding<String>,
        icon: String,
        isSecure: Bool = false
    ) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.smBody)
                .foregroundStyle(Color.smGoldSoft)
                .smTracking(1.6)

            HStack {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundStyle(Color.smTextDisabled)
                    .frame(width: 40)

                if isSecure {
                    SecureField(placeholder, text: text)
                        .font(.smBody)
                        .foregroundStyle(Color.smTextDisabled)
                } else {
                    TextField(placeholder, text: text)
                        .font(.smBody)
                        .foregroundStyle(Color.smTextDisabled)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 50)
            .background(Color.smBlack)
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderSubtle))
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }

    private func securityTile(icon: String, label: String, value: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundStyle(Color.smTextPlaceholder)
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.smLabel)
                    .foregroundStyle(Color.smTextTertiary)
                Text(value)
                    .font(.smCaption)
                    .foregroundStyle(Color.smTextPrimary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(13)
        .background(Color.black.opacity(0.4).blur(radius: 2))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderSubtle))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    NavigationStack {
        SignUpView()
            .environmentObject(AppRouter())
    }
}
