//
//  AppTheme.swift
//  Akshara
//
//  Global design system — single source of truth for all visual tokens.
//  Every component should reference these values instead of hard-coding.
//

import UIKit

// MARK: - AppTheme

enum AppTheme {

    // MARK: - Colors

    enum Colors {
        /// Warm cream background matching the reference design
        static let background = UIColor(hex: "#F5F0E8")

        /// Coral/red accent used for user name highlight and "See all"
        static let accent = UIColor(hex: "#E8493A")

        /// Primary dark text color
        static let primaryText = UIColor(hex: "#1A1A1A")

        /// Secondary muted text for subtitles, authors
        static let secondaryText = UIColor(hex: "#8A8A8A")

        /// Pill background (unselected state)
        static let pillBackground = UIColor(hex: "#EDEDED")

        /// Pill border color (unselected)
        static let pillBorder = UIColor(hex: "#D5D5D5")

        /// Selected pill background (dark)
        static let pillSelected = UIColor(hex: "#1A1A1A")

        /// Selected pill text
        static let pillSelectedText = UIColor.white

        /// Unselected pill text
        static let pillText = UIColor(hex: "#3A3A3A")

        /// Dark tab bar background
        static let tabBar = UIColor(hex: "#1C1C1E")

        /// Tab bar unselected icon tint
        static let tabBarInactive = UIColor(hex: "#8E8E93")

        /// Tab bar selected icon tint
        static let tabBarActive = UIColor(hex: "#F5F0E8")

        /// Card shadow color
        static let shadow = UIColor.black.withAlphaComponent(0.12)

        /// Notification badge background
        static let notificationBadge = UIColor(hex: "#1A1A1A")

        /// Subtle separator / divider
        static let separator = UIColor(hex: "#E0DBD2")
    }

    // MARK: - Typography

    enum Fonts {
        /// Large greeting heading — "What will you listen today?"
        static func heading(size: CGFloat = 28) -> UIFont {
            .systemFont(ofSize: size, weight: .bold)
        }

        /// Section titles — "Drama", "Detective"
        static func sectionTitle(size: CGFloat = 20) -> UIFont {
            .systemFont(ofSize: size, weight: .bold)
        }

        /// Greeting name — "Hey, Steve!"
        static func greeting(size: CGFloat = 26) -> UIFont {
            .systemFont(ofSize: size, weight: .medium)
        }

        /// Body text — book titles
        static func body(size: CGFloat = 15) -> UIFont {
            .systemFont(ofSize: size, weight: .semibold)
        }

        /// Caption text — author names
        static func caption(size: CGFloat = 13) -> UIFont {
            .systemFont(ofSize: size, weight: .regular)
        }

        /// Pill label
        static func pill(size: CGFloat = 14) -> UIFont {
            .systemFont(ofSize: size, weight: .medium)
        }

        /// "See all" link text
        static func link(size: CGFloat = 14) -> UIFont {
            .systemFont(ofSize: size, weight: .semibold)
        }
    }

    // MARK: - Layout Constants

    enum Layout {
        /// Horizontal padding from screen edges
        static let horizontalPadding: CGFloat = 20

        /// Vertical spacing between major sections
        static let sectionSpacing: CGFloat = 28

        /// Book card corner radius
        static let cardCornerRadius: CGFloat = 16

        /// Category pill corner radius (capsule)
        static let pillCornerRadius: CGFloat = 18

        /// Pill height
        static let pillHeight: CGFloat = 36

        /// Pill horizontal padding
        static let pillHorizontalPadding: CGFloat = 18

        /// Spacing between pills
        static let pillSpacing: CGFloat = 10

        /// Book card width
        static let bookCardWidth: CGFloat = 160

        /// Book card cover height (3:4 ratio from width)
        static let bookCoverHeight: CGFloat = 210

        /// Spacing between book cards
        static let bookCardSpacing: CGFloat = 16

        /// Avatar size
        static let avatarSize: CGFloat = 44

        /// Notification button size
        static let notificationButtonSize: CGFloat = 44

        /// Shadow radius for cards
        static let shadowRadius: CGFloat = 12

        /// Shadow offset
        static let shadowOffset = CGSize(width: 0, height: 4)

        /// Shadow opacity
        static let shadowOpacity: Float = 0.12

        /// Tab bar height
        static let tabBarHeight: CGFloat = 88

        /// Tab bar corner radius
        static let tabBarCornerRadius: CGFloat = 24
    }

    // MARK: - Animation

    enum Animation {
        static let defaultDuration: TimeInterval = 0.25
        static let springDamping: CGFloat = 0.8
        static let springVelocity: CGFloat = 0.5
    }
}

// MARK: - UIColor Hex Extension

extension UIColor {
    convenience init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            red: CGFloat(r) / 255,
            green: CGFloat(g) / 255,
            blue: CGFloat(b) / 255,
            alpha: CGFloat(a) / 255
        )
    }
}
