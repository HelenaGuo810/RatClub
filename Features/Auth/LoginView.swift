import SwiftUI

// MARK: - Log In Screen (node 4:922)
// "Welcome Back – Ready to crush your next session?"
struct LoginView: View {
    @EnvironmentObject private var router: AppRouter
    @Environment(\.dismiss) private var dismiss

    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showSignUp = false

    var body: some View {
        ZStack {
            Color.smBlack.ignoresSafeArea()

            // Background dim gym photo effect
            LinearGradient(
                colors: [.black.opacity(0.8), .black.opacity(0), .black],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // Glow orbs
            Circle()
                .fill(Color.smGold.opacity(0.05))
                .frame(width: 256)
                .blur(radius: 60)
                .offset(x: -120, y: -300)

            Circle()
                .fill(Color.smGold.opacity(0.05))
                .frame(width: 256)
                .blur(radius: 60)
                .offset(x: 150, y: 400)

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Brand logo
                    VStack(spacing: 4) {
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 24))
                            .foregroundStyle(Color.smGold)
                        Text("SPOT-ME")
                            .font(.smBodySmall)
                            .foregroundStyle(Color.smGold)
                            .smTracking(1.6)
                    }
                    .padding(.bottom, 64)

                    // Card
                    VStack(alignment: .leading, spacing: 40) {
                        // Title
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Welcome Back")
                                .font(.smH1)
                                .foregroundStyle(Color.smTextPrimary)
                                .smTracking(-0.64)
                            Text("Ready to crush your next session?")
                                .font(.smBody)
                                .foregroundStyle(Color.smTextCream.opacity(0.8))
                        }

                        // Form
                        VStack(spacing: 24) {
                            SMInputField(
                                label: "EMAIL",
                                placeholder: "athlete@spot-me.com",
                                text: $email,
                                icon: "envelope"
                            )

                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text("PASSWORD")
                                        .font(.smLabel)
                                        .foregroundStyle(Color.smGold.opacity(0.8))
                                        .smTracking(0.7)
                                    Spacer()
                                    Button("Forgot?") {}
                                        .font(.smCaption)
                                        .foregroundStyle(Color.smTextCream)
                                }
                                .padding(.leading, 4)

                                HStack {
                                    Image(systemName: "lock")
                                        .font(.system(size: 12))
                                        .foregroundStyle(Color.smTextPlaceholder)
                                        .frame(width: 32)

                                    if showPassword {
                                        TextField("", text: $password)
                                            .font(.smBody)
                                            .foregroundStyle(Color.smTextPlaceholder)
                                    } else {
                                        SecureField("••••••••", text: $password)
                                            .font(.smBody)
                                            .foregroundStyle(Color.smTextPlaceholder)
                                    }

                                    Button {
                                        showPassword.toggle()
                                    } label: {
                                        Image(systemName: showPassword ? "eye.slash" : "eye")
                                            .font(.system(size: 14))
                                            .foregroundStyle(Color.smTextPlaceholder)
                                    }
                                }
                                .padding(.horizontal, 16)
                                .frame(height: 56)
                                .background(Color.smBlack)
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderSubtle))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            }

                            // CTA
                            Button {
                                router.logIn()
                            } label: {
                                HStack(spacing: 8) {
                                    Text("Continue")
                                        .font(.smButtonLarge)
                                        .foregroundStyle(.black)
                                        .smTracking(-0.24)
                                    Image(systemName: "arrow.right")
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundStyle(.black)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(Color.smGold)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .shadow(color: Color.smGold.opacity(0.15), radius: 10, y: 4)
                            }
                        }

                        // OR divider + social
                        VStack(spacing: 40) {
                            HStack {
                                Rectangle().fill(Color.smBorderSubtle).frame(height: 1)
                                Text("OR ACCESS VIA")
                                    .font(.smCaption)
                                    .foregroundStyle(Color.smTextCream.opacity(0.4))
                                    .padding(.horizontal, 16)
                                Rectangle().fill(Color.smBorderSubtle).frame(height: 1)
                            }

                            HStack(spacing: 12) {
                                socialButton(label: "GOOGLE")
                                socialButton(label: "iOS")
                            }
                        }
                    }
                    .padding(25)
                    .background(Color(hex: "#0e0e0e"))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.smBorderSubtle))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .shadow(color: Color.smGold.opacity(0.15), radius: 10, y: 4)

                    // Footer
                    HStack(spacing: 4) {
                        Text("New to the community?")
                            .font(.smBody)
                            .foregroundStyle(Color.smTextCream)
                        NavigationLink("Sign Up") { SignUpView() }
                            .font(.smBody)
                            .foregroundStyle(Color.smGold)
                    }
                    .padding(.top, 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 40)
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
        }
    }

    private func socialButton(label: String) -> some View {
        Text(label)
            .font(.smBodySmall)
            .foregroundStyle(Color.smTextCream)
            .frame(maxWidth: .infinity)
            .frame(height: 48)
            .background(Color.smBlack)
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderSubtle))
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

// MARK: - Reusable Input Field
struct SMInputField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.smLabel)
                .foregroundStyle(Color.smGold.opacity(0.8))
                .smTracking(0.7)
                .padding(.leading, 4)

            HStack {
                Image(systemName: icon)
                    .font(.system(size: 12))
                    .foregroundStyle(Color.smTextPlaceholder)
                    .frame(width: 32)

                TextField(placeholder, text: $text)
                    .font(.smBody)
                    .foregroundStyle(Color.smTextPlaceholder)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
            }
            .padding(.horizontal, 16)
            .frame(height: 56)
            .background(Color.smBlack)
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.smBorderSubtle))
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }
}

#Preview {
    NavigationStack {
        LoginView()
            .environmentObject(AppRouter())
    }
}
