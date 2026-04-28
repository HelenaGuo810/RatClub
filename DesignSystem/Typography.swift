import SwiftUI

// MARK: - Spot-Me Design System: Typography
// Font: Lexend (all weights) – add via Info.plist / SPM if needed.
// Falls back to system font when Lexend is unavailable.

extension Font {

    // MARK: Headings
    static var smHero: Font { lexend(48, weight: .regular) }
    static var smH1: Font    { lexend(32, weight: .regular) }
    static var smH2: Font    { lexend(24, weight: .regular) }
    static var smH3: Font    { lexend(20, weight: .regular) }
    static var smH4: Font    { lexend(16, weight: .regular) }

    // MARK: Body
    static var smBodyLarge: Font  { lexend(18, weight: .regular) }
    static var smBody: Font       { lexend(16, weight: .regular) }
    static var smBodySmall: Font  { lexend(14, weight: .regular) }

    // MARK: Caption / Label
    static var smCaption: Font  { lexend(12, weight: .regular) }
    static var smLabel: Font    { lexend(10, weight: .regular) }

    // MARK: Button
    static var smButtonLarge: Font  { lexend(24, weight: .regular) }
    static var smButtonMedium: Font { lexend(16, weight: .regular) }
    static var smButtonSmall: Font  { lexend(12, weight: .regular) }

    // MARK: Private helper
    private static func lexend(_ size: CGFloat, weight: Font.Weight) -> Font {
        if UIFont.familyNames.contains("Lexend") {
            return .custom("Lexend", size: size).weight(weight)
        }
        return .system(size: size, weight: weight, design: .default)
    }
}

// MARK: - Tracking (letter-spacing) helpers
extension View {
    func smTracking(_ tracking: CGFloat) -> some View {
        self.tracking(tracking)
    }
}
