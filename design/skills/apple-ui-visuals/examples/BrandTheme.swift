import SwiftUI

/// Brand colors are named by role and resolve per appearance. Views never see a hex value.
enum Brand {
    static let surface = Color(light: 0xF8E9D1, dark: 0x251B16)
    static let text = Color(light: 0x342219, dark: 0xFBEBD0)
    static let secondary = Color(light: 0x684F3F, dark: 0xD6BFA2)
    static let action = Color(light: 0x743519, dark: 0xFFBC86)
    static let onAction = Color(light: 0xFFF3DF, dark: 0x24150E)

    /// A brand face for titles only. `relativeTo` keeps Dynamic Type working.
    static func title(_ size: CGFloat) -> Font { .custom("Newsreader", size: size, relativeTo: .largeTitle) }
}

extension Color {
    init(light: UInt32, dark: UInt32) {
        func rgb(_ hex: UInt32) -> (CGFloat, CGFloat, CGFloat) {
            (CGFloat(hex >> 16 & 0xFF) / 255, CGFloat(hex >> 8 & 0xFF) / 255, CGFloat(hex & 0xFF) / 255)
        }
        #if canImport(UIKit)
        self.init(uiColor: UIColor { traits in
            let (r, g, b) = rgb(traits.userInterfaceStyle == .dark ? dark : light)
            return UIColor(red: r, green: g, blue: b, alpha: 1)
        })
        #else
        self.init(nsColor: NSColor(name: nil) { appearance in
            let (r, g, b) = rgb(appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? dark : light)
            return NSColor(srgbRed: r, green: g, blue: b, alpha: 1)
        })
        #endif
    }
}

extension View {
    /// Glass belongs to floating controls. Older systems get an opaque surface with the same shape.
    @ViewBuilder func floatingControl() -> some View {
        if #available(iOS 26, macOS 26, *) {
            glassEffect(.regular.interactive(), in: .capsule)
        } else {
            background(Brand.surface, in: .capsule).overlay { Capsule().stroke(Brand.secondary.opacity(0.4)) }
        }
    }
}

struct BrandedArticle: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Winter on the river").font(Brand.title(34)).accessibilityAddTraits(.isHeader)
                Text("Three days upstream from Oak Street").foregroundStyle(Brand.secondary)
                Text("The ice came early this year. By the second morning the crossing below the mill was solid enough to walk, and the ferry had stopped for the season.")
                Button {} label: { Text("Save Offline").foregroundStyle(Brand.onAction) }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .padding(.top, 8)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .foregroundStyle(Brand.text)
        .tint(Brand.action)
        .background(Brand.surface)
        .overlay(alignment: .bottomTrailing) {
            Button("Listen", systemImage: "headphones") {}
                .buttonStyle(.plain)
                .padding(.horizontal, 18)
                .frame(minHeight: 44)
                .floatingControl()
                .padding()
        }
    }
}
