import CoreText
import SwiftUI

/// Sumi Earth 1.1 tokens, resolved per appearance.
enum Theme {
    static let paper = Color(light: 0xF8E9D1, dark: 0x251B16)
    static let text = Color(light: 0x342219, dark: 0xFBEBD0)
    static let muted = Color(light: 0x684F3F, dark: 0xD6BFA2)
    static let line = Color(light: 0xD8BE98, dark: 0x624533)
    static let earth = Color(light: 0x743519, dark: 0xFFBC86)
    static let onSolid = Color(light: 0xFFF3DF, dark: 0x24150E)

    static func registerFonts() {
        let urls = Bundle.main.urls(forResourcesWithExtension: "ttf", subdirectory: nil) ?? []
        CTFontManagerRegisterFontURLs(urls as CFArray, .process, true, nil)
    }
}

extension Font {
    /// Newsreader is for names and headings. Everything else uses the system font.
    static func newsreader(_ size: CGFloat, relativeTo style: TextStyle) -> Font {
        .custom("Newsreader16pt16pt-Regular", size: size, relativeTo: style)
    }
}

extension Color {
    init(light: UInt32, dark: UInt32) {
        #if os(macOS)
        self.init(nsColor: NSColor(name: nil) { appearance in
            NSColor(Color(hex: appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? dark : light))
        })
        #else
        self.init(uiColor: UIColor { UIColor(Color(hex: $0.userInterfaceStyle == .dark ? dark : light)) })
        #endif
    }

    nonisolated init(hex: UInt32) {
        self.init(.sRGB, red: Double(hex >> 16 & 0xFF) / 255, green: Double(hex >> 8 & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}
