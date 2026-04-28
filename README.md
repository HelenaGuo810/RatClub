# Spot-Me – Find Your Perfect Gym Buddy

A SwiftUI iOS 17+ app that connects athletes with training partners, spotters, and workout crews nearby.

## Project Structure

```
SpotMe/
├── SpotMeApp.swift              # App entry point + AppRouter
├── ContentView.swift            # Main tab bar + bottom nav
│
├── Features/                    # One folder per screen / module
│   ├── Landing/
│   │   └── LandingView.swift    # Landing / marketing page
│   ├── Auth/
│   │   ├── LoginView.swift      # Sign in
│   │   └── SignUpView.swift     # Create account
│   ├── Onboarding/
│   │   └── OnboardingView.swift # Athletic profile setup (4-step form)
│   ├── Matching/
│   │   └── MatchingMapView.swift# Map + buddy cards + request match
│   ├── Community/
│   │   └── CommunityFeedView.swift # Posts, buddy search, progress
│   ├── GymNet/
│   │   └── GymNetView.swift     # GymNet Hub, suggested buddies, local groups
│   └── Chat/
│       ├── ChatListView.swift   # Conversation list
│       └── ChatDetailView.swift # Thread + AI suggested invite + smart replies
│
├── Core/
│   ├── Network/
│   │   └── APIClient.swift      # Async/await HTTP wrapper, endpoint definitions
│   └── Extensions/
│       └── (add helpers here)
│
└── DesignSystem/
    ├── Color+Theme.swift        # All Figma color tokens (smGold, smBgPrimary, …)
    └── Typography.swift         # Font helpers (smH1…smLabel, smBody…)
```

## Screens Implemented

| Screen | Figma Node | Description |
|---|---|---|
| Landing | 4:506 | Hero, CTA, bento stats grid, footer |
| Sign Up | 4:843 | Create account form |
| Log In | 4:922 | Welcome back form |
| Onboarding | 4:1492 | 4-section athletic profile builder |
| Matching Map | 4:1093 | MapKit map + search/filter + buddy card |
| Community Feed | 4:1347 | Posts (buddy search + progress cards) |
| GymNet Hub | 3:252 | Suggested buddies, featured gym, local groups |
| Chat List | 4:992 | Conversation list with online indicator |
| AI Chat | 4:618 | Thread + AI invite card + smart replies |

## Design System

- **Font:** Lexend (all weights). Add via SPM or copy `.ttf` files into the project and register in `Info.plist`. The code falls back to the system font automatically.
- **Primary Accent:** `#FFD700` / `#facc15` (gold)
- **Background hierarchy:** `#000000` → `#09090b` → `#18181b` → `#1e2020` → `#282a2b`
- **All tokens** are in `DesignSystem/Color+Theme.swift` as `Color.smXxx` static properties.

## Getting Started

1. **Open in Xcode 15+** (iOS 17 target)
2. Select your development team in _Signing & Capabilities_
3. Add the Lexend font family (optional – system font fallback is built-in)
4. Update `APIClient.baseURL` with your backend URL
5. Build & run on a simulator or device

## Tech Stack

| Layer | Technology |
|---|---|
| UI | SwiftUI |
| Navigation | `NavigationStack` + `TabView` |
| Maps | `MapKit` (SwiftUI API) |
| Networking | `URLSession` async/await |
| State | `@StateObject` / `@EnvironmentObject` |
| Minimum iOS | 17.0 |
