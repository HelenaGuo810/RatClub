import SwiftUI

// MARK: - Spot-Me Design System: Color Tokens
// Extracted from Figma file: GymBuddy (M71W3SQBkfdgM67zN6T2s6)

extension Color {

    // MARK: Backgrounds
    /// True black – app root background
    static let smBlack = Color(hex: "#000000")
    /// Darkest surface – primary screen bg (#09090b)
    static let smBgPrimary = Color(hex: "#09090b")
    /// Card / sheet surface (#18181b)
    static let smBgSurface = Color(hex: "#18181b")
    /// Elevated card (#1a1c1c)
    static let smBgCard = Color(hex: "#1a1c1c")
    /// Chat bubble incoming / post card (#1e2020)
    static let smBgElevated = Color(hex: "#1e2020")
    /// Input / secondary surface (#282a2b)
    static let smBgInput = Color(hex: "#282a2b")
    /// Dark chip / toggle (#333535)
    static let smBgChip = Color(hex: "#333535")

    // MARK: Accent Gold (SF: yellow)
    /// Primary CTA gold – matches #FFD700
    static let smGold = Color(hex: "#FFD700")
    /// Slightly muted gold – matches #facc15 (Tailwind yellow-400)
    static let smGoldSoft = Color(hex: "#facc15")
    /// Dark text on gold buttons (#705e00)
    static let smGoldDark = Color(hex: "#705e00")
    /// Gold glow overlay (rgba(250,204,21,0.1))
    static let smGoldOverlay = Color(hex: "#facc15").opacity(0.1)
    /// Gold border tint (rgba(250,204,21,0.2))
    static let smGoldBorder = Color(hex: "#facc15").opacity(0.2)

    // MARK: Text
    /// Brightest body text (#e2e2e2)
    static let smTextPrimary = Color(hex: "#e2e2e2")
    /// Warm off-white (#fff6df)
    static let smTextWarm = Color(hex: "#fff6df")
    /// Cream – subtitles (#d0c6ab)
    static let smTextCream = Color(hex: "#d0c6ab")
    /// Muted body (#a1a1aa)
    static let smTextSecondary = Color(hex: "#a1a1aa")
    /// Dimmed (#71717a)
    static let smTextTertiary = Color(hex: "#71717a")
    /// Placeholder (#52525b)
    static let smTextPlaceholder = Color(hex: "#52525b")
    /// Faint zinc (#3f3f46)
    static let smTextDisabled = Color(hex: "#3f3f46")

    // MARK: Borders
    /// Default border (#27272a)
    static let smBorderDefault = Color(hex: "#27272a")
    /// Elevated border (#3f3f46)
    static let smBorderElevated = Color(hex: "#3f3f46")
    /// Subtle overlay border (rgba(255,255,255,0.1))
    static let smBorderSubtle = Color.white.opacity(0.1)
    /// Card border (rgba(39,39,42,0.5))
    static let smBorderCard = Color(hex: "#27272a").opacity(0.5)
}

// MARK: - Hex Initialiser
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
